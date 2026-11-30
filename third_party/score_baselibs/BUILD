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
load(":external_scope_stub.bzl", "external_scope_stub")

exports_files(["restore_qnx8_poll_workaround.patch"])

# Covers transitive @score_baselibs packages until migrated to eclipse-score/communication's per-package stubs.
external_scope_stub(
    name = "score_baselibs_scope",
    scope_paths = ["@score_baselibs//score:__subpackages__"],
    visibility = ["//score:__subpackages__"],
)
