# kagent-group-access

Per-group access for [kagent](https://github.com/kagent-dev/kagent): a controller build that verifies
OIDC tokens and lets each identity-provider group use only the agents it is given.

## Why

kagent checks an authorizer before every action: starting a chat, listing agents, changing
configuration, reading conversations. The controller kagent ships always uses one that allows
everything, and no setting changes that. So once someone signs in, they can use every agent and
every credential those agents hold, and change any of them.

kagent leaves the policy to whoever runs it, on purpose: its design for this,
[EP-1270](https://github.com/kagent-dev/kagent/blob/v1.0.2/design/EP-1270-scoped-authorization.md),
lists roles and policies as non-goals. Its library, `app.Run`, accepts an authenticator and an
authorizer of your own. This repository is a controller built that way.

It also fixes a second gap. In `trusted-proxy` mode the stock controller reads a token's claims
without checking its signature, and trusts the network to keep everything but the sign-in proxy
away. A policy that grants access by group needs the `groups` claim to be real, so this controller
verifies every token against the issuer.

## Status

Not built yet. The `main.go` here is a placeholder that exits with an error. What's planned:

- **Token verification.** The signature against the issuer's published keys, then the issuer,
  audience and expiry. Users keep the IDs kagent's own `trusted-proxy` mode gives them, so existing
  conversations keep their owner.
- **Groups to agents.** A group's members see and use the agents it lists. Only groups marked
  `manage` can create or change agents and other configuration, or list everyone's conversations.
  Anything not granted is refused.
- **A config file**, mounted beside kagent's own:

  ```yaml
  issuer: https://id.example.com
  audiences: [kagent]
  groupsClaim: groups          # the default
  groups:
    admins:
      manage: true             # every agent, and may change configuration
    family:
      agents: [kagent/hass, kagent/assistant]
  ```

It is built against kagent 1.0.2 and has to be rebuilt for each kagent release, because it
embeds kagent's controller.

Upstream may make this unnecessary. Two open kagent issues would let the stock controller do it:
[#3941](https://github.com/kagent-dev/kagent/issues/3941) (OIDC groups to namespaces) and
[#3326](https://github.com/kagent-dev/kagent/issues/3326) (the authorizer as a webhook).

## Developing

```sh
make check   # gofmt, go vet, and the tests
make build   # static Linux binary in ./bin
```

## Contributing

This repository is mirrored to GitHub as
[stump-wtf/kagent-group-access](https://github.com/stump-wtf/kagent-group-access). The mirror is
read-only, so pull requests opened there can't be merged. Issues there are welcome.

## License

Apache-2.0, the same as kagent. See [LICENSE](LICENSE). The controller's `main.go` will be kagent's
own, changed, and keeps kagent's notice.
