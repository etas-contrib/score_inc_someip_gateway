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
load("//third_party/score_baselibs:external_scope_stub.bzl", "external_scope_stub")

exports_files([
    "proxy_usage_marker_order.patch",
    "service_discovery_event_order.patch",
])

# Covers @score_communication packages and swaps to //score/mw/com/dependability:mw_com upon migration.
external_scope_stub(
    name = "mw_com_scope",
    scope_paths = [
        "@score_communication//score/mw/com:__subpackages__",
        "@score_communication//score/memory/shared:__subpackages__",
        "@score_communication//score/message_passing:__subpackages__",
    ],
    visibility = ["//score:__subpackages__"],
)
