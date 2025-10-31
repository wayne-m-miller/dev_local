# Development Environment - Vagrant Box

The development environment Vagrant Box is built using Hashicorp Packer. This repository contains the required files to build the Vagrant box.

## Ubuntu Desktop

 `18.04.02 LTS`

## Requirements

The following software must be installed/present on your local machine before you can use `packer`:

  - [**Packer**](http://www.packer.io/)
  - [**Vagrant**](http://vagrantup.com/)
  - [**VirtualBox**](https://www.virtualbox.org/)

## How to Build?

Behind the proxy, manual download is required to provision the image.

#### OS ISO 

download iso from:
  https://www.ubuntu.com/download/desktop/thank-you?country=US&version=18.04.2&architecture=amd64
to ./iso
  
click the `SHA256 checksum` url link
  https://www.ubuntu.com/download/desktop
  
```
<c02cccf8...400aeb2>  *ubuntu-18.04.2-desktop-amd64.iso
<a4671bb7...1b28d4f>  *ubuntu-18.04.2-live-server-amd64.iso

```
update `iso_checksum` value with the `ubuntu-18.04.2-desktop-amd64.iso` in ./dev_ubu-dsk.json
      



Assuming you have installed all the required software (listed above) 

Ensure VirtualBox application is closed.


set PATH=%ProgramFiles%\HashiCorp\Packer;%ProgramFiles(x86)%\Vagrant;%ProgramFiles%\Oracle\VirtualBox;%SystemPath%
cd C:\Projects\cwp\dev\dev-ubu-dsk
set PACKER_LOG=1

dial tcp 127.0.0.1:10000: connectex: An attempt was made to access a socket in a way forbidden by its access permissions
 

In a git bash shell, enable `dev shell`
```bash
shell_dev
```

Build the image,
```bash
PACKER_LOG=1 packer build dev_ubu-dsk.json
```

After a few minutes, `packer` should tell you the Vagrant Box was created successfully.

## How to Test?

There is a `Vagrantfile` at the root-level of this repository that you can use to test the Vagrant box.

1. Open the Vagrantfile
1. Update the `virtualbox.vm.box` parameter with the build output Name
1. Run the following command:

```
$ vagrant up
```

## How to Publish?
Publishing the Vagrant Box is currently a manual process. It should be uploaded to AWS S3 bucket `gcd-development-environment` at the `hp-id-dev` AWS account. Once the upload is complete, changes the artifact permission to grant read-access to everyone.


debug
PACKER_LOG=1 or packer build -debug dev_debian.json

# TODO: Enhancements
https://github.com/EugenMayer/packer-vagrant/blob/master/debian/debian9.json
https://hub.docker.com/r/klabs/forgetproxy/

ipv6 disable:
  https://github.com/kwilczynski/packer-templates/blob/master/scripts/common/disable-ipv6.sh
  http://biplane.com.au/blog/?p=122


#!/bin/bash


    virtualbox-iso: * TCP_NODELAY set
    virtualbox-iso: * Connected to (nil) (15.85.195.199) port 8080 (#0)
    virtualbox-iso: * Establish HTTP proxy tunnel to github.com:443
    virtualbox-iso: * Proxy auth using Basic with user 'AUTH\milleway'
    virtualbox-iso: > CONNECT github.com:443 HTTP/1.1
    virtualbox-iso: > Host: github.com:443
    virtualbox-iso: > Proxy-Authorization: Basic QVVUSFxtaWxsZXdheTo=
    virtualbox-iso: > User-Agent: curl/7.52.1
    virtualbox-iso: > Proxy-Connection: Keep-Alive
