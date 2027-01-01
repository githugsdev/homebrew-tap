# GitHugs tap

My terminal tools for [Homebrew](https://brew.sh). There's a prompt with a heart, `git hug` for when git yells at you, and `git bye` for when you're done for the night.

```
brew install githugsdev/tap/githugs
```

See it at [githugs.dev/terminal](https://githugs.dev/terminal).

## Shipping a new version

This part is for me.

1. Tag it in the githugs repo:

   ```
   git tag v1.5.1
   git push origin v1.5.1
   ```

2. Come back here and run this with the same number:

   ```
   sh update.sh githugs 1.5.1
   ```

3. Commit and push.

## License

[MIT](LICENSE)
