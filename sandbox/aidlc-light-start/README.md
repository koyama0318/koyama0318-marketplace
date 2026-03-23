## Setup

1.プラグインを追加

```sh
/plugin marketplace add ../../.claude-plugin/marketplace.json
/plugin install aidlc-light@koyama0318-plugins
```

```sh
/plugin uninstall aidlc-light@koyama0318-plugins
```

参考: [discover-plugins](https://code.claude.com/docs/en/discover-plugins#add-from-local-paths)

2.`setting.json`を記入

```json
{
  "enabledPlugins": {
    "aidlc-light@koyama0318-plugins": true
  }
}
```

## setup local

```sh
claude --plugin-dir ../../plugins/aidlc-light
```
