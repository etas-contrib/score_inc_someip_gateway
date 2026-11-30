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

"""Macro creating certified-scope stubs for external dependency packages."""

load(
    "@score_tooling//bazel/rules/rules_score:rules_score.bzl",
    "component",
    "dependable_element",
    "unit",
)

visibility(["//..."])

def external_scope_stub(
        name,
        scope_paths,
        integrity_level = "B",
        maturity = "development",
        visibility = None):
    """Creates certified-scope stub targets for external dependency packages.

    Args:
        name: Base name for generated <name>_unit, <name>_component, and <name> targets.
        scope_paths: List of Bazel package scope labels passed to unit.scope.
        integrity_level: ASIL integrity level forwarded to dependable_element.
        maturity: Validation maturity level forwarded to unit and dependable_element.
        visibility: Visibility forwarded to dependable_element.
    """
    unit(
        name = name + "_unit",
        implementation = [],
        maturity = maturity,
        scope = scope_paths,
        target_compatible_with = [
            "@platforms//os:linux",
            "@platforms//cpu:x86_64",
        ],
        tests = [],
        unit_design = [],
        visibility = ["//visibility:private"],
    )

    component(
        name = name + "_component",
        components = [":" + name + "_unit"],
        target_compatible_with = [
            "@platforms//os:linux",
            "@platforms//cpu:x86_64",
        ],
        tests = [],
        visibility = ["//visibility:private"],
    )

    dependable_element(
        name = name,
        architectural_design = [],
        components = [":" + name + "_component"],
        dependability_analysis = [],
        integrity_level = integrity_level,
        maturity = maturity,
        requirements = [],
        target_compatible_with = [
            "@platforms//os:linux",
            "@platforms//cpu:x86_64",
        ],
        tests = [],
        visibility = visibility,
    )
