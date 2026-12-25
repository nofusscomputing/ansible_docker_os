<div align="center" width="100%">


# No Fuss Computing - Ansible Docker Operating System

<br>

![Project Status](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fnofusscomputing%2Fcenturion_erp%2Frefs%2Fheads%2Fdevelopment%2F.centurion%2Fproject_status.json)

![GitHub Release](https://img.shields.io/github/v/release/nofusscomputing/ansible_docker_os?sort=date&style=plastic&logo=github&label=Release&color=000) [![Docker Pulls](https://img.shields.io/docker/pulls/nofusscomputing/ansible-docker-os?style=plastic&logo=docker&color=0db7ed)](https://hub.docker.com/r/nofusscomputing/ansible-docker-os)

<br>

![Gitlab forks count](https://img.shields.io/badge/dynamic/json?label=Forks&query=%24.forks_count&url=https%3A%2F%2Fgitlab.com%2Fapi%2Fv4%2Fprojects%2F47330754%2F&color=ff782e&logo=gitlab&style=plastic) ![Gitlab stars](https://img.shields.io/badge/dynamic/json?label=Stars&query=%24.star_count&url=https%3A%2F%2Fgitlab.com%2Fapi%2Fv4%2Fprojects%2F47330754%2F&color=ff782e&logo=gitlab&style=plastic) [![Open Issues](https://img.shields.io/badge/dynamic/json?color=ff782e&logo=gitlab&style=plastic&label=Open%20Issues&query=%24.statistics.counts.opened&url=https%3A%2F%2Fgitlab.com%2Fapi%2Fv4%2Fprojects%2F47330754%2Fissues_statistics)](https://gitlab.com/nofusscomputing/projects/ansible/ansible_docker_os/-/issues)


<br>

![GitHub forks](https://img.shields.io/github/forks/NoFussComputing%2fansible_docker_os?logo=github&style=plastic&color=000000&labell=Forks) ![GitHub stars](https://img.shields.io/github/stars/NoFussComputing%2fansible_docker_os?color=000000&logo=github&style=plastic) ![Github Watchers](https://img.shields.io/github/watchers/NoFussComputing%2fansible_docker_os?color=000000&label=Watchers&logo=github&style=plastic)

<br>

This project is hosted on our [Gitea](https://nofusscomputing.com/git/docker/ansible_docker_os) instance and has read-only mirrors on [Github](https://github.com/NoFussComputing/ansible_docker_os) and [Gitlab](https://gitlab.com/nofusscomputing/projects/ansible/ansible_docker_os).


----

**Stable Branch**

![GitHub Actions Workflow Status](https://img.shields.io/github/actions/workflow/status/nofusscomputing/ansible_docker_os/ci.yaml?branch=master&style=plastic&logo=github&label=Build&color=%23000)

----

**Development Branch** 

![GitHub Actions Workflow Status](https://img.shields.io/github/actions/workflow/status/nofusscomputing/ansible_docker_os/ci.yaml?branch=development&style=plastic&logo=github&label=Build&color=%23000)

----
<br>

</div>

links:

- [Issues](hhttps://nofusscomputing.com/git/docker/ansible_docker_os/issues)

- [Merge Requests (Pull Requests)](https://nofusscomputing.com/git/docker/ansible_docker_os/pulls)



## Description 

These docker containers are intended to simulate a full operating system install for the sole purpose of automated testing. The aim is that these containers only contain the default set of software for the specified operating system, in this case Debian and Ubuntu. No Desktop environment is included. A SSH server has been added to the containers on `TCP/22` with the credentials of `root:admin` being availble. Theses containers **should not** be deployed to a production environment as part of an installation-This is not their purpose, they should only be used for testing what ever you are developing

Use cases include and not limited to:

- Ansible role/collection/playbook testing/deployment *(this is the reason we built these containers)*

- Script testing

- CI/CD as the base image


These containers are deployed to [Docker Hub](https://hub.docker.com/r/nofusscomputing/ansible-docker-os)


### Container Tags

These images are tagged using the following format: `{release}-{operating system}-{operating system major release version}`

- `{release}` *What release it is, will either be latest, dev, or semver*

- `{operating system}` *The Operating System used*

- `{operating system major release version}` *The major version of the Operating system release*

i.e. A Debian 11 image from the unstable (development) branch, would have a container tag of `dev-debian-11`

Pull the container with `docker pull nofusscomputing/ansible-docker-os:{container tag}`


## Contributing
All contributions for this project must conducted from our [Gitea](hhttps://nofusscomputing.com/git/docker/ansible_docker_os/issues) instance.

For further details on contributing please refer to the [contribution guide](CONTRIBUTING.md).


## Other

This repo is release under this [license](LICENSE)

