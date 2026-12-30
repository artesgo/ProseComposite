When analyzing code and performing updates, refer to the ponytail skill

see ponytail for more information.

After each prompt

Before replying, verify your changes and run git commit using the user's full prompt as the commit message, preserving line breaks. Include only your changes for that prompt. Leave unrelated staged and unstaged changes untouched. Skip empty commits. Report the commit hash or explain why the commit failed.

Before pushing

Before git push, bump the patch version in package.json and src-tauri/tauri.conf.json.