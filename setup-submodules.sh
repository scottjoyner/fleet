#!/bin/bash
# Setup script for scottjoyner fleet repository
# Adds all local repos as git submodules

FLEET_ROOT="$PWD"
GIT_DIR="$HOME/git"

echo "=== Fleet Repository Submodule Setup ===" 
echo ""

# Function to add a submodule
add_submodule() {
    local repo_name=$1
    local repo_path="$GIT_DIR/$repo_name"
    
    if [ ! -d "$repo_path/.git" ]; then
        echo "Adding submodule: $repo_name"
        git submodule add ../$repo_name "$FLEET_ROOT/$repo_name" 2>/dev/null || \
        git submodule add "../$GIT_DIR/$repo_name" "$FLEET_ROOT/$repo_name" 2>/dev/null
        
        if [ $? -eq 0 ]; then
            cd "$FLEET_ROOT" && git commit -m "Add $repo_name as submodule" 2>/dev/null || true
        else
            echo "Could not add: $repo_name"
        fi
    else
        echo "Already exists: $repo_name (skipping)"
    fi
}

# Add all repositories as submodules
add_submodule "askHR"
add_submodule "auto-assign"
add_submodule "auto-assist"
add_submodule "auto-ingest"
add_submodule "bitcracker"
add_submodule "clustered-compute"
add_submodule "dxvk"
add_submodule "fragview"
add_submodule "G1a"
add_submodule "hermes-agent"
add_submodule "hf"
add_submodule "john"
add_submodule "librepods"
add_submodule "lineage"
add_submodule "minio-audit"
add_submodule "mlib"
add_submodule "phonelog"
add_submodule "portfolio-management"
add_submodule "puggy"
add_submodule "tigerchain"
add_submodule "video-automation"
add_submodule "whisper.cpp"

echo ""
echo "=== Setup Complete ==="
echo ""
echo "To commit these submodules, run:"
echo "  cd ~/git/fleet && git add . && git commit -m 'Add all repos to fleet'"
echo ""
echo "To push to GitHub (after auth is set up):"
echo "  cd ~/git/fleet && git push ssh-origin HEAD --all"