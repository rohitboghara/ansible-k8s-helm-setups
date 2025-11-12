# Ansible Kubernetes Setup

Automated Kubernetes cluster deployment using Ansible playbooks.

## 🚀 Features

- Automated K8s cluster installation
- Support for multiple Linux distributions
- HA control plane support

## 📋 Prerequisites

- Ansible 2.5 or newer
- Ubuntu 16+/Debian/CentOS 9.x
- Python 3.x
- SSH access to all nodes
- Root or sudo privileges

## 🛠️ Installation

```bash
# Clone the repository
git clone https://github.com/rohitboghara/ansible-k8s-setups.git
cd ansible-k8s-setups

# Install required Ansible collections
ansible-galaxy collection install -r requirements.yml
```

## ⚙️ Configuration

Edit the inventory file `hosts.ini`:

```ini
[masters]
k8s-master ansible_host=192.168.1.10 ansible_user=root

[nodes]
k8s-node1 ansible_host=192.168.1.11 ansible_user=root
k8s-node2 ansible_host=192.168.1.12 ansible_user=root

[kube-cluster:children]
masters
nodes
```


```yaml
# Kubernetes version
kube_version: 1.28.0

# Container runtime
container_runtime: containerd



```

## 🚀 Usage

Deploy the cluster:

```bash
ansible-playbook -i hosts.ini playbook.yml --ask-become-pass
```

Verify cluster status:

```bash
kubectl get nodes
kubectl get pods -A
```

## 📁 Project Structure

```
ansible-k8s-setups/
├── hosts.ini
├── roles/
│   ├── docker/
│   ├── k8s/
├── playbook.yml
├── requirements.yml
└── README.md
```

## 🔧 Available Playbooks

- `plybook.yml` - Complete cluster deployment
- `service-management.yml` - All Service Manager Start Stop and Restart

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

This project is licensed under the MIT License.

## 👤 Author

**Rohit Boghara**

- GitHub: [@rohitboghara](https://github.com/rohitboghara)

## ⭐ Show your support

Give a ⭐️ if this project helped you!
