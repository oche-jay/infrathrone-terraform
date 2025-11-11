# Infrathrone Terraform

### How to run

install tfenv
```
  git clone --depth=1 https://github.com/tfutils/tfenv.git ~/.tfenv
  echo 'export PATH=$PATH:$HOME/.tfenv/bin' >> ~/.bashrc
  source ~/.bashrc
```
then

```
tfenv init
terraform plan
```

### How to auth to GCP

` gcloud auth application-default login`

### adding ssh keys to the project
Let GCP do this for you e.g
```
gcloud compute ssh --zone "europe-west2-a" "bastion-prod" --project <PROJECT_NAME>
```

will generate ssh keyppairs on your local machine (e.g. ~/.ssh/google_compute_engine), and add the public key to all the servers in your project. You can then use ssh-agent and use the key to traverse hosts in your project

```
ssh-add  ~/.ssh/google_compute_engine
ssh -A <PUBLIC-IP_OF_HOST>
```
