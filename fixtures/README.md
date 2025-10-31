# Fixtures


## Folders ending in `---.` 

These represent folders/files prefixed w/ a dot, `.`.  Prefixed dots removed from files/folders in 
this repo to ensure git ignored folders/files of the same name can be tracked in this repo.


### Kube Control authentication configurations

AWS CLI 
```yaml
users:
- name: arn:aws:eks:<region>:<acct-num>:cluster/<cluster-name>
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1alpha1
      command: aws
      args:
      - --region
      - <aws-region>
      - eks
      - get-token
      - --cluster-name
      - <cluster-name>
      - --role-arn
      - arn:aws:iam::<aws-acct-num>:role/<role-prefix>-<region>-<cluster-role>
      env:
      - name: AWS_DEFAULT_PROFILE
        value: <cntry-code>_<scope-abbrev>_<region-abbrev>_ro
      - name: AWS_PROFILE
        value: <cntry-code>_<scope-abbrev>_<region-abbrev>_ro
      interactiveMode: IfAvailable
      provideClusterInfo: false
```

AWS IAM authenticator
```yaml
- name: arn:aws:eks:<region>:<acct-num>:cluster/<cluster-name>
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1alpha1
      command: aws-iam-authenticator
      args:
      - token
      - -i
      - kube002-us-east-1-c
      - -r
      - arn:aws:iam::<aws-acct-num>:role/<role-prefix>-<region>-<cluster-role>
      - --forward-session-name
      env: null
      interactiveMode: IfAvailable
      provideClusterInfo: false
```
