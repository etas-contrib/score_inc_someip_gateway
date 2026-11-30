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

load("@score_tooling//bazel/rules/rules_score:rules_score.bzl", "dependable_element")

dependable_element(
    name = "someip_gateway",
    architectural_design = ["//score/someip_gateway/dependability/architectural_design:software_architectural_design"],
    components = [
        "//score/socom:socom_component",
        "//score/gateway_ipc_binding:gateway_ipc_binding_component",
    ],
    dependability_analysis = [],
    integrity_level = "B",
    maturity = "development",
    requirements = [
        "//score/someip_gateway/dependability/requirements/assumed_system:assumed_system_requirements",
        "//score/someip_gateway/dependability/requirements/feature_requirements:feature_requirements_someip_gateway",
    ],
    target_compatible_with = [
        "@platforms//os:linux",
        "@platforms//cpu:x86_64",
    ],
    tests = [],
    visibility = ["//visibility:public"],
    deps = [
        "//third_party/score_baselibs:score_baselibs_scope",
        "//third_party/score_communication:mw_com_scope",
    ],
)
