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