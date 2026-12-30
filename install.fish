#!/usr/bin/env fish
# install.fish - link this package's skills into every agent.
#
# Layout after running:
#   ~/.agents/skills/<name>          -> <pkg>/skills/<name>
#   ~/.claude/skills/<name>          -> ~/.agents/skills/<name>
#   ~/.codex/skills/<name>           -> ~/.agents/skills/<name>  (.system untouched)
#   ~/.config/opencode/skills/<name> -> ~/.agents/skills/<name>
#   ~/.cursor/skills/<name>          -> ~/.agents/skills/<name>
#   ~/.copilot/skills/<name>         -> ~/.agents/skills/<name>
#   ~/.hermes/skills/<name>          -> ~/.agents/skills/<name>
#   impeccable: each agent gets its own provider build (they differ per agent).
#
# Idempotent: rerun any time. Never overwrites a real directory; prints "skip" instead.
# Keep this package folder where it is: everything is symlinked to it.

set -l pkg (realpath (status dirname))
set -l shared ~/.agents/skills
set -l hermes_home ~/.hermes
set -q HERMES_HOME; and set hermes_home $HERMES_HOME
set -l fanout ~/.claude/skills ~/.codex/skills ~/.config/opencode/skills ~/.cursor/skills ~/.copilot/skills $hermes_home/skills

function _link -a src dest
    if test -L $dest
        set -l cur (readlink $dest)
        if test "$cur" = "$src"
            return
        end
        if test -e $dest
            set -l a (realpath $dest)
            set -l b (realpath $src)
            if test "$a" = "$b"
                return
            end
            echo "skip    $dest (already links to $cur)"
            return
        end
        rm $dest   # dangling link, replace it
    else if test -e $dest
        echo "skip    $dest (real dir, leaving it)"
        return
    end
    ln -s $src $dest
    echo "linked  $dest"
end

mkdir -p $shared $fanout

# 1. Impeccable: one provider build per agent (not shared)
_link $pkg/impeccable/claude/impeccable ~/.claude/skills/impeccable
_link $pkg/impeccable/agents/impeccable $shared/impeccable
_link $pkg/impeccable/hermes/impeccable $hermes_home/skills/impeccable

# 2. Shared skills -> ~/.agents/skills
for s in $pkg/skills/*/
    set s (string trim -r -c / $s)
    test -f $s/SKILL.md; or continue
    _link $s $shared/(basename $s)
end

# 3. Fan out ~/.agents/skills -> every agent (impeccable already handled)
for t in $fanout
    # prune dangling links that pointed into ~/.agents/skills
    for l in $t/*
        if test -L $l; and not test -e $l; and string match -q "$shared/*" (readlink $l)
            rm $l
            echo "pruned  $l"
        end
    end
    for s in $shared/*
        set -l name (basename $s)
        test "$name" = impeccable; and continue
        test -f $s/SKILL.md; or continue
        _link $s $t/$name
    end
end

# 4. Privacy defaults found in the audit
mkdir -p ~/.impeccable
if not test -e ~/.impeccable/config.json
    echo '{"telemetry": false}' > ~/.impeccable/config.json
    echo "wrote   ~/.impeccable/config.json (telemetry off)"
end

functions -e _link
echo "done. Restart your agents so they rescan skills."
