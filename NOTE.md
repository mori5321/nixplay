
shell hook で こんな感じのことはできる。
nix develop では動くが、nix-direnv では動かない。
lorri なら動くらしいが、lorriはMacOS(arm)では動かない

```
shellHook = ''
  task up

  on_exit() {
    task down
  }

  trap on_exit EXIT
'';
```


process-compose が 何度も起動するのも確かに微妙なので、こればかりは手動起動でも良いかもしれない
