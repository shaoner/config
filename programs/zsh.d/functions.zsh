function jira_create() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <title>"
        return 1
    fi
    local type="${JIRA_ISSUE_TYPE:=Story}"
    local story_points="${JIRA_STORY_POINTS:=1}"
    local component=$JIRA_COMPONENT
    local team="$JIRA_TEAM"
    local labels="$JIRA_LABELS"
    local initiative="${JIRA_EPIC_PARENT}"
    local title="$*"

    # Select epic parent
    local epics=$(jira issue list -P $initiative --plain --delimiter " | " --columns KEY,SUMMARY --no-headers)
    local choices=(${(f)epics})
    for i in {1..$#choices}; do
        echo "[$((i-1))] $choices[$i]"
    done
    read "selection?Enter index (0-$(($#choices - 1))): "
    local parent=$choices[$((selection + 1))]
    local parent_id=-1
    if [[ ! -n "$parent" ]]; then
        echo "Error: Invalid selection."
        return 1
    else
        parent_id="${parent%% | *}"
    fi
    # Create a temporary file
    local tmpfile
    tmpfile=$(mktemp /tmp/jira-body.XXXXXX)
    # Open the editor (default to emacs)
    ${EDITOR:-emacs} "$tmpfile"
    # Read the content from the file
    local content
    content=$(<"$tmpfile")
    # Clean up
    rm -f "$tmpfile"
    # Run the command if there's content
    if [[ -n "$content" ]]; then
        jira issue create -t "Story" -s "$title" -C "$program" -l "$labels" -b "$content" -P "$parent_id" --custom "Team=$team" --custom="story-points=1" --no-input --web
    else
        echo "Aborted."
    fi
}
