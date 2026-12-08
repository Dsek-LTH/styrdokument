set quiet

test:
    #!/bin/sh
    errs=0
    for file in $(fd --extension "typ" .); do
        echo "⚙️ $file"
        just compile "$file"
        if [ $? -ne 0 ]; then
            ((errs++))
        fi
    done
    if [ "$errs" -eq 0 ]; then
        echo "✅ No compilation errors"
    else
        echo "❌ Compilation errors in $errs files"
        exit 1
    fi

[private]
compile file:
    typst compile --root . '{{ file }}' - > /dev/null
