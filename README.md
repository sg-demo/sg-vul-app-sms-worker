# sg-vul-app-sms-worker

Sms worker: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-messaging`
- Version: 1.2.0

## Build

```
docker build -t sms-worker .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
