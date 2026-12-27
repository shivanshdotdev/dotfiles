
lc() {
    if [[ $# -ne 2 || ! "$1" =~ ^[0-9]+$ || ! "$2" =~ ^[0-9]+$ ]]; then
        echo "Usage: lc <sequence_number> <leetcode_problem_id>"
        return 1
    fi

    local num="$1"
    local problem_id="$2"
    local limit=100
    local skip=$(( problem_id - (problem_id % limit) ))
    local response
    local problem=""

    local prefix="P$(printf '%02d' "$num")"

    echo "Looking up LeetCode #$problem_id..."

    while (( skip >= 0 )); do
        echo "Searching batch: $skip - $((skip + limit - 1))"

        local gql_query="
        query {
            problemsetQuestionList: questionList(
                categorySlug: \"\"
                skip: $skip
                limit: $limit
                filters: {}
            ) {
                questions: data {
                    questionFrontendId
                    title
                    difficulty
                }
            }
        }"

        local payload
        payload=$(jq -n --arg query "$gql_query" '{query: $query}')

        response=$(curl -fsS 'https://leetcode.com/graphql' \
            -H 'Content-Type: application/json' \
            --data-raw "$payload") || {
                echo "LeetCode API request failed."
                return 1
            }

        problem=$(jq -c --arg id "$problem_id" \
            '.data.problemsetQuestionList.questions[]
             | select(.questionFrontendId == $id)' \
            <<< "$response")

        [[ -n "$problem" ]] && break

        skip=$(( skip - limit ))
    done

    if [[ -z "$problem" ]]; then
        echo "Problem #$problem_id not found."
        return 1
    fi

    local title difficulty formatted_title filename

    title=$(jq -r '.title' <<< "$problem")
    difficulty=$(jq -r '.difficulty' <<< "$problem")

    formatted_title=$(jq -r \
        '.title | split(" - ") | map(gsub("[^A-Za-z0-9]"; "")) | join("_")' \
        <<< "$problem")

    filename="${prefix}_${formatted_title}_${problem_id}.java"

    if [[ -e "$filename" ]]; then
        echo "File already exists: $filename"
        return 1
    fi

    touch "$filename" || return 1

    echo ""
    echo "Problem:    $title"
    echo "Difficulty: $difficulty"
    echo "Created:    $filename"
}
