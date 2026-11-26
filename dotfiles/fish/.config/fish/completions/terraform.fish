
function __complete_terraform
    set -lx COMP_LINE (commandline -cp)
    test -z (commandline -ct)
    and set COMP_LINE "$COMP_LINE "
    /Users/johnlago/src/devbox-examples/cloud_development/terraform/.devbox/nix/profile/default/bin/terraform
end
complete -f -c terraform -a "(__complete_terraform)"

