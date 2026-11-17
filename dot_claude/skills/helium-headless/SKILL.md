---
name: helium-headless
description: Drive a headless Helium browser that is signed in to everything the user's Helium is, over CDP with Playwright or Puppeteer. Use whenever a task needs a browser, such as logged-in pages, JS-rendered sites, clicking through a web UI, or taking screenshots.
argument-hint: [port, default 9222]
---

# Helium headless

Start it in the background:

```bash
~/.local/bin/helium-headless [port]
```

The port defaults to 9222. Pick another if it's taken (`aws-sso-login` uses 9333). Each launch refreshes a private copy of the Helium profile at `~/.cache/helium-headless/profile` and runs Helium headless on that copy with CDP on 127.0.0.1. Wait until `curl -s http://127.0.0.1:<port>/json/version` answers before connecting.

## Connecting

- Playwright: `chromium.connectOverCDP('http://127.0.0.1:9222')`, then use `browser.contexts()[0]`. That context holds the signed-in profile, and `newContext()` would start one with no logins. `playwright-core` is in `tsjs/node_modules` of the schemata monorepo.
- Puppeteer: `puppeteer.connect({ browserURL: 'http://127.0.0.1:9222' })` using `puppeteer-core`.

## When done

Stop Helium with `pkill -f "remote-debugging-port=<port>"`. The profile copy holds live session cookies, so never commit, upload or share it.
