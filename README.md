# id_vtailnet

`vtailnet`: the tailnet policy's tool. Written in
[Voltaic](https://github.com/Industrial/voltaic) on
[id_effect](https://github.com/Industrial/id_effect).

- `fetch`, `diff`, `validate` and `rollback` talk to the Tailscale API;
- `check` probes the fleet (ssh, deploys, caches, NFS, scrapes, dashboards, the
  relay) from every online host: the lockout check;
- `apply --yes` is the guarded apply: save the live policy, validate, check
  before, post with `If-Match`, check after, and post the saved policy back if
  the after-check fails.

`vtailnet --help` lists the options (`--policy`, `--facts`, `--state`).
Applying needs a Tailscale credential in the environment.

## Install

```nix
inputs.id_vtailnet.url = "github:Industrial/id_vtailnet/v0.1.0";
# then inputs.id_vtailnet.packages.${system}.default, or overlays.default (pkgs.id_vtailnet)
```

or `cargo install id_vtailnet` (the binary is `vtailnet`).

## History

Extracted with its history from
[nixos-dotfiles](https://github.com/Industrial/nixos-dotfiles) `rust/tools/vtailnet`,
which still wraps it with the fleet's policy and facts (`features/fleet/vtailnet.nix`).

## License

MIT
