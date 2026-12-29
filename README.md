# GitHugs tap

My terminal tools for [Homebrew](https://brew.sh). It's a prompt with a heart and `git hug` for when git yells at you.

```
brew install githugsdev/tap/githugs
```

See it at [githugs.dev/terminal](https://githugs.dev/terminal).

## Shipping a new version

This part is for me.

1. Tag it in the githugs repo:

   ```
   git tag v1.1.1
   git push origin v1.1.1
   ```

2. Come back here and run this with the same number:

   ```
   sh update.sh githugs 1.1.1
   ```

3. Commit and push.

## License

[MIT](LICENSE)
