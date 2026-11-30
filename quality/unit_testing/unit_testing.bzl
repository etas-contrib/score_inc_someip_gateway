# *******************************************************************************
# Copyright (c) 2026 Contributors to the Eclipse Foundation
#
# See the NOTICE file(s) distributed with this work for additional
# information regarding copyright ownership.
#
# This program and the accompanying materials are made available under the
# terms of the Apache License Version 2.0 which is available at
# https://www.apache.org/licenses/LICENSE-2.0
#
# SPDX-License-Identifier: Apache-2.0
# *******************************************************************************

"""Macro for declaring C++ unit tests that also run on QNX."""

load("@rules_cc//cc:defs.bzl", "cc_test")
load("@score_qnx_unit_tests//:defs.bzl", "cc_test_qnx")

visibility(["//..."])

def _forwarding_test_impl(ctx):
    actual = ctx.attr.actual
    default_info = actual[DefaultInfo]
    executable = default_info.files_to_run.executable

    # Build the exec command with resolved file paths from forwarded_files.
    parts = [executable.short_path]
    for f in ctx.files.forwarded_files:
        parts.append('"{}"'.format(f.short_path))
    parts.append('"$@"')

    out = ctx.actions.declare_file(ctx.label.name)
    ctx.actions.write(
        output = out,
        content = "#!/bin/bash\nexec {}\n".format(" ".join(parts)),
        is_executable = True,
    )

    runfiles = ctx.runfiles(files = [executable] + ctx.files.forwarded_files)
    if default_info.default_runfiles:
        runfiles = runfiles.merge(default_info.default_runfiles)
    if default_info.data_runfiles:
        runfiles = runfiles.merge(default_info.data_runfiles)

    for d in ctx.attr.forwarded_files:
        di = d[DefaultInfo]
        if di.default_runfiles:
            runfiles = runfiles.merge(di.default_runfiles)

    return [DefaultInfo(
        executable = out,
        runfiles = runfiles,
    )]

_forwarding_test = rule(
    implementation = _forwarding_test_impl,
    test = True,
    attrs = {
        "actual": attr.label(
            mandatory = True,
            cfg = "target",
        ),
        "forwarded_files": attr.label_list(
            doc = "Files to pass as positional args to the actual test executable, in order.",
            default = [],
            allow_files = True,
        ),
        # Implicit dependencies used by Bazel to generate coverage reports.
        "_collect_cc_coverage": attr.label(
            default = "@bazel_tools//tools/test:collect_cc_coverage",
            executable = True,
            cfg = config.exec(exec_group = "test"),
        ),
        "_lcov_merger": attr.label(
            default = configuration_field(fragment = "coverage", name = "output_generator"),
            executable = True,
            cfg = config.exec(exec_group = "test"),
        ),
    },
)

def cc_unit_test(name, target_compatible_with = None, tags = None, visibility = None, **kwargs):
    """Declares a C++ unit test with Linux and QNX targets behind a forwarding test.

    Args:
      name: Target name of the public forwarding test.
      target_compatible_with: Platform constraints forwarded to the public forwarding test
        so incompatible platforms are skipped cleanly.
      tags: Additional tags. Must not contain the tag unit, which is added automatically.
      visibility: Visibility forwarded to the Linux and forwarding test targets.
      **kwargs: Additional parameters forwarded to cc_test. size and timeout cannot be
        overridden. @score_baselibs//score/language/safecpp/coverage_termination_handler
        and @googletest//:gtest_main are added to deps, and aborts_upon_exception is added
        to features. Use cc_test directly when a test requires custom defaults.
    """
    tags = list(tags) if tags else []
    deps = [
        "@score_baselibs//score/language/safecpp/coverage_termination_handler",
        "@googletest//:gtest_main",
    ] + (kwargs.pop("deps", None) or [])
    features = [
        "aborts_upon_exception",
    ] + (kwargs.pop("features", None) or [])

    if "unit" in tags:
        fail("'unit' tag already provided, please refrain from adding it manually.")

    name_linux = "{}_linux".format(name)
    name_qnx = "{}_qnx".format(name)

    cc_test(
        name = name_linux,
        size = "small",
        timeout = "short",
        features = features,
        tags = tags + ["manual"],
        visibility = visibility,
        deps = deps,
        **kwargs
    )

    cc_test_qnx(
        name = name_qnx,
        cc_test = name_linux,
        tags = ["manual"],
    )

    _forwarding_test(
        name = name,
        actual = select({
            "@platforms//os:qnx": name_qnx,
            "//conditions:default": name_linux,
        }),
        forwarded_files = select({
            "@platforms//os:qnx": [
                "@score_qnx_unit_tests//src:init",
                ":{}_pkg_tar".format(name_qnx),
            ],
            "//conditions:default": [],
        }),
        tags = tags + ["unit"],
        target_compatible_with = target_compatible_with,
        visibility = visibility,
    )
