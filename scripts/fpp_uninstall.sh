#!/bin/bash

# fpp-plugin-FauxLite uninstall script.
# This runs BEFORE the plugin directory is deleted — clean up everything
# we created outside the plugin directory (the plugin settings file and
# the plugindata state file; the single plugin log is left for FPP to
# rotate/purge as usual).

. ${FPPDIR}/scripts/common

# FPP sets FPP_PLUGIN_REINSTALL=1 when this is the uninstall half of a
# plugin reinstall (which runs on FPP core upgrades — deleting the
# config file there wipes every user setting). Keep user data then.
if [ "${FPP_PLUGIN_REINSTALL:-0}" != "1" ]; then
    rm -f "${MEDIADIR}/config/plugin.fpp-plugin-FauxLite"
    rm -rf "${MEDIADIR}/plugindata/fpp-plugin-FauxLite"
fi

# Older FPP majors have no plugin unload — restart fppd there.
( set +u; source "${FPPDIR:-/opt/fpp}/scripts/common" && set +u; setSetting restartFlag 1 ) || true
