# aether-metrics

A Discord bot that shows live CPU and RAM usage of a server and warns when the load is high. It runs in Docker, and Terraform can deploy it to AWS.

## How it works

- One message in the `live-metrics` channel is edited on every interval, so the channel stays clean.
- A separate alert is sent when CPU reaches 80% or RAM reaches 90%, at most once every 5 minutes.

## Run locally

1. Create a bot in the [Discord Developer Portal](https://discord.com/developers/applications) and invite it to one server with permission to send messages.
2. Create a text channel named `live-metrics`.
3. Start the bot:
   ```bash
   docker build -t aether-metrics .
   docker run -d --name aether-agent --pid host -e DISCORD_TOKEN=... aether-metrics
   ```

| Variable | Default | Description |
|---|---|---|
| `DISCORD_TOKEN` | required | Bot token |
| `MONITOR_INTERVAL` | `30` | Pause between updates, in seconds |

## Deploy to AWS

Terraform creates a VPC and a `t3.micro` instance that runs the published `banemen/aether-monitor` image. SSH is open only to the address you run Terraform from.

```bash
cd infra/terraform
export TF_VAR_discord_token=...
terraform init
terraform apply
```

The token and the SSH key are stored in the Terraform state, so never commit it. Remove everything with `terraform destroy`.

## Limitations

- The bot watches one server and posts to one Discord server.
- Thresholds are constants in `src/monitor.py`.

## License

MIT
