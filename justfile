## Daily commands
##
## Run `just` to list the recipes. The default target is `pixel@morphine`;
## Home Manager is integrated into both nix-darwin and NixOS systems, so
## `just switch` applies system and user configuration together.
##
## just fmt                              # Format Nix sources with Alejandra
## just lint                             # Run Statix and deadnix
## just eval [target]                    # Evaluate a Darwin or NixOS system derivation
## just check [target]                   # Evaluate the selected system and check the flake
## just plan [target]                    # Preview required downloads and builds
## just build [target]                   # Build into ./result without activation
## just diff [target]                    # Build and compare with the running system
## just switch [target]                  # Build and activate via sudo
## just update                           # Update all inputs in flake.lock
## just update nixpkgs home-manager      # Update only selected inputs
## just generations                      # List system generations
## just rollback                         # Activate the previous generation
## just rollback 42                      # Activate a specific generation
## just generations-clean                # Keep only the current generation
## just gc                               # Collect unused paths, keeping generations
##

# Override the default host with `just host=user@hostname <recipe>`, or pass a
# target directly: `just eval pixel@vm`.
set shell := ["zsh", "-eu", "-o", "pipefail", "-c"]
set positional-arguments

host := "pixel@morphine"
rebuild := if os() == "macos" { "darwin-rebuild" } else { "nixos-rebuild" }

# List the available commands.
default: help

[group('meta')]
help:
    @just --list --unsorted

# Display the locked flake inputs.
[group('meta')]
metadata:
    nix flake metadata --no-write-lock-file

# List the flake outputs.
[group('meta')]
show:
    nix flake show --no-write-lock-file

# Explore this configuration interactively (e.g. darwinConfigurations, nixosConfigurations).
[group('meta')]
repl:
    nix repl --no-write-lock-file .

# Evaluate the selected Darwin or NixOS system derivation without building or activating it.
[group('quality')]
eval target=host:
    @if nix eval --no-write-lock-file --apply "x: builtins.elem \"$1\" (builtins.attrNames x)" .#darwinConfigurations | grep -q true; then \
        nix eval --raw --no-write-lock-file ".#darwinConfigurations.\"$1\".system.drvPath"; \
    else \
        nix eval --raw --no-write-lock-file ".#nixosConfigurations.\"$1\".config.system.build.toplevel.drvPath"; \
    fi
    @echo

# Check the flake without building derivations (e.g. `just check --all-systems`).
[group('quality')]
check *flags:
    nix flake check --no-build --no-write-lock-file "$@"

# Format the repository's Nix sources using the configured formatter.
[group('quality')]
fmt:
    nix fmt .

# Check Nix style and unused bindings without editing files.
[group('quality')]
lint:
    statix check .
    deadnix -f

# Preview the downloads and builds needed for the selected system.
[group('system')]
plan target=host:
    {{rebuild}} build --dry-run --no-write-lock-file --flake ".#$1"

# Build the system and Home Manager into ./result without activating them.
[group('system')]
build target=host:
    {{rebuild}} build --print-build-logs --no-write-lock-file --flake ".#$1"

# Build and compare package versions and sizes against the running system.
[group('system')]
diff target=host: (build target)
    nix store diff-closures /run/current-system ./result

# Build and run activation checks without switching permanently.
[group('system')]
[macos]
check-activation target=host:
    sudo darwin-rebuild check --print-build-logs --no-write-lock-file --flake ".#$1"

# Build and activate temporarily without adding a boot entry.
[group('system')]
[linux]
test target=host:
    sudo nixos-rebuild test --print-build-logs --no-write-lock-file --flake ".#$1"

# Build and apply the system and Home Manager; asks for administrator access.
[group('system')]
switch target=host:
    sudo {{rebuild}} switch --print-build-logs --no-write-lock-file --flake ".#$1"

# List system generations.
[group('system')]
[macos]
generations:
    sudo darwin-rebuild --list-generations

# List system generations.
[group('system')]
[linux]
generations:
    sudo nixos-rebuild list-generations

# Delete all non-current generations; removes rollback history.
# Run `just gc` afterwards to reclaim unreferenced store paths.
[group('system')]
generations-clean:
    sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations old

# Restore the previous generation, or a specific one: `just rollback 42`.
[group('system')]
[macos]
rollback generation="":
    if [[ -n "$1" ]]; then \
        sudo darwin-rebuild switch --switch-generation "$1"; \
    else \
        sudo darwin-rebuild switch --rollback; \
    fi

# Restore the previous generation (or switch to a specific profile generation).
[group('system')]
[linux]
rollback generation="":
    if [[ -n "$1" ]]; then \
        sudo nix-env --profile /nix/var/nix/profiles/system --switch-generation "$1" && \
        sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch; \
    else \
        sudo nixos-rebuild switch --rollback; \
    fi

# Update all inputs, or selected ones: `just update nixpkgs home-manager`.
[group('inputs')]
update *inputs:
    nix flake update "$@"

# Collect unused store paths while retaining existing system generations.
[group('maintenance')]
gc:
    sudo nix store gc

# Collect garbage and optimise store.
[group('maintenance')]
gc-optimise:
    sudo nix store gc
    sudo nix store optimise

# Show store roots that may keep old builds alive (including ./result).
[group('maintenance')]
gc-roots:
    nix-store --gc --print-roots

# Verify store contents; does not repair or delete anything (can be slow).
[group('maintenance')]
verify-store:
    nix store verify --all --no-trust
