#!/system/bin/sh
# Migrate only the temporary camera ANGLE setting; preserve all other choices.
pkgs=$(settings get global angle_gl_driver_selection_pkgs)
vals=$(settings get global angle_gl_driver_selection_values)
[ "$pkgs" = null ] && exit 0
newpkgs=; newvals=; changed=0
while [ -n "$pkgs" ]; do
    pkg=${pkgs%%,*}; val=${vals%%,*}
    case "$pkgs" in *,*) pkgs=${pkgs#*,};; *) pkgs=;; esac
    case "$vals" in *,*) vals=${vals#*,};; *) vals=;; esac
    if [ "$pkg" = com.oplus.camera ] && [ "$val" = angle ]; then
        val=native; changed=1
    fi
    if [ -n "$newpkgs" ]; then newpkgs="$newpkgs,$pkg"; newvals="$newvals,$val"
    else newpkgs=$pkg; newvals=$val; fi
done
if [ "$changed" = 1 ]; then
    settings put global angle_gl_driver_selection_pkgs "$newpkgs"
    settings put global angle_gl_driver_selection_values "$newvals"
fi
