#!/bin/bash
#
# BASH
#
# Copyright 2021-2025 MicroEJ Corp. All rights reserved.
# Use of this source code is governed by a BSD-style license that can be found with this software.

# 'debug.sh' implementation for Zephyr.

# 'debug.sh' is responsible for flashing the executable file on the target device and launch a GDB session.

set -euo pipefail

current_dir=$(pwd)
scripts_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd) || exit
veeport_dir="${scripts_dir}/../../.."
west_build_dir="${scripts_dir}/.."

cd "${west_build_dir}" || exit

if [ -d "${veeport_dir}/.venv" ]; then
	if [[ -v DEPLOY_ENV ]]; then
		echo "Already in a virtual environment"
	else
		source ${veeport_dir}/.venv/Scripts/activate
	fi
else
	echo "[WARNING] west is called outside the venv."
	echo "[WARNING] Be sure to have all the required tools installed on your machine."
	echo "[WARNING] If you want to use the venv, run scripts/setup.sh to create the venv and install the required tools."
fi

west debug "${WEST_FLASH_PARAM}"

cd "${current_dir}" || exit
