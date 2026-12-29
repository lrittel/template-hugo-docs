# Runs every check.
[group("test")]
check: run-tests

[group("test")]
clean-test-projects:
    find test -path "*/files" -exec rm -rf \{\} \+

[group("test")]
[positional-arguments]
_create-test-project name *EXTRA_ARGS:
    mkdir -p "test/{{ name }}/files"

    shift && \
        copier copy . "test/{{ name }}/files" --trust \
            "$@"

    # The flake only sees files that Git tracks, and Hugo reads the Git history.
    git -C "test/{{ name }}/files" init --quiet
    git -C "test/{{ name }}/files" add --all
    git -C "test/{{ name }}/files" \
        -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false \
        commit --quiet --message "test project"

    if [ -e "test/{{ name }}/files/.envrc" ]; then direnv allow "test/{{ name }}/files"; fi

[group("test")]
create-test-projects: clean-test-projects
    mkdir -p test

    # A new project, with the default answers.
    just _create-test-project example \
        --defaults \
        --data project_name="test-case"

    # Only docs/, for a repository that has its own development environment.
    just _create-test-project docs-only \
        --defaults \
        --data project_name="test-case" \
        --data 'project_description=It'"'"'s a "test": with quotes' \
        --data sections='[concepts, changelog]' \
        --data dev_environment=false

[group("test")]
_run-test name:
    #!/usr/bin/env bash
    set -euxo pipefail

    test_dir="$(realpath "test/{{ name }}")"
    test_script="$(realpath "$test_dir/run_test.sh")"

    # cd to control the directory that gets mounted into the Docker container.
    cd "$test_dir/files"

    if [ -x "$test_script" ]; then
        echo "running $test_script ..."
        # Avoid infinite recursion in case of bugs.
        export JUSTFILE_CEILING="$test_dir"
        direnv exec "." "$test_script"
        echo "$test_script done"
    else
        echo "$test_script does not exist, skipping tests for \"{{ name }}\""
    fi

[group("test")]
run-tests: \
        clean-test-projects \
        create-test-projects
    #!/usr/bin/env bash
    set -euxo pipefail

    for d in test/*; do
        just _run-test "$(basename "$d")"
    done

