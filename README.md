Runs openclaw ai in local docker instance.

PRE-CLEAN:
1) In main.tf, delete the provider, host line, ... that's my own local junk. I use podman instead of docker.

SETUP
1) Make a copy of terraform.tfvars.sample, and as name: terraform.tfvars
2) In terraform.tfvars, add your Gemini api key and define your own password

3) Run commands:
> terraform init
> terraform apply

docker_container.openclaw will be created
docker_image.openclaw will be created
docker_volume.openclaw_config will be created
Apply complete! Resources: 3 added, 0 changed, 0 destroyed.

4) Navigate to
> http://localhost:18789/
Open side bar: "Control" > "Overview" 

Leave token empty, use password (from step2)

Expected Behavior, on success: Snapshot status turns from red to green (OK)
Expected Behavior: Open side bar: "Chat" > "Chat". Ask a question and your gemini llm answers.


Debugging tools:

> podman ps

Getting onto the instance: (replace 6c3...)
>podman exec -it 6c308005c97e /bin/bash
        > openclaw configure


CLEAN UP
>terraform destroy
OBSERVED ISSUE: Error: Error waiting for container removal

Also observed when re-applying. I can apply twice or destroy-apply.

5) Adding Telegram bot.
Create bot account via @BotFather. Add api key to terraform.tfvars. Restart OpenClaw.
Human messages bot, and gets a pairing code and Telegram user id.
write command in Chat: 
 > openclaw pairing approve telegram PAIRING_CODE

Verification:
 Chat: 
  > please send message "Hello World" to telegram user id: TELEGRAM_USER_ID

  RESTART and self notes
  docker ps -a
  docker start CONTAINER_ID
  podman system connection default podman-machine-default-root
  podman --connection podman-machine-default-root pull fourplayers/openclaw:latest
