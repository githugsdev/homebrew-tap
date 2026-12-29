# GitHugs tap

My terminal tools for [Homebrew](https://brew.sh).

| Tool | What it does | Get it |
| --- | --- | --- |
| [git hug](https://github.com/githugsdev/git-hug) | Tells you what went wrong when git yells at you | `brew install githugsdev/tap/git-hug` |
| [Boop](https://githugs.dev/boop) | A little zsh prompt with a heart | `brew install githugsdev/tap/boop` |

## Shipping a new version

This part is for me.

1. Tag it in the tool's own repo:

   ```
   git tag v1.0.1
   git push origin v1.0.1
   ```

2. Come back here and run this with the same number:

   ```
   sh update.sh git-hug 1.0.1
   ```

3. Commit and push.

## License

[MIT](LICENSE)
