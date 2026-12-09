Started by user PU1KUMARI@HANOVER.COM

Obtained Jenkinsfile from git https://dev.azure.com/HanoverTechnicalArchitecture/Infrastructure/_git/htg-win-upgrades
[Pipeline] Start of Pipeline
[Pipeline] node
Running on Jenkins
 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace
[Pipeline] {
[Pipeline] withEnv
[Pipeline] {
[Pipeline] timeout
Timeout set to expire in 2 days 0 hr
[Pipeline] {
[Pipeline] timestamps
[Pipeline] {
[Pipeline] stage
[Pipeline] { (Checkout Azure Repo)
[Pipeline] checkout
19:34:54  The recommended git tool is: git
19:34:54  using credential TF-user
19:34:54   > git rev-parse --resolve-git-dir /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.git # timeout=10
19:34:54  Fetching changes from the remote Git repository
19:34:54   > git config remote.origin.url https://dev.azure.com/HanoverTechnicalArchitecture/Infrastructure/_git/htg-win-upgrades # timeout=10
19:34:54  Fetching upstream changes from https://dev.azure.com/HanoverTechnicalArchitecture/Infrastructure/_git/htg-win-upgrades
19:34:54   > git --version # timeout=10
19:34:54   > git --version # 'git version 2.52.0'
19:34:54  using GIT_ASKPASS to set credentials Azure read only PAT for GIT checkout of ADO repos
19:34:54   > git fetch --tags --force --progress -- https://dev.azure.com/HanoverTechnicalArchitecture/Infrastructure/_git/htg-win-upgrades +refs/heads/*:refs/remotes/origin/* # timeout=10
19:34:55   > git rev-parse refs/remotes/origin/Test2^{commit} # timeout=10
19:34:55  Checking out Revision 171ae3893ef0542de096ee9f294c564daf07156b (refs/remotes/origin/Test2)
19:34:55   > git config core.sparsecheckout # timeout=10
19:34:55   > git checkout -f 171ae3893ef0542de096ee9f294c564daf07156b # timeout=10
19:34:55  Commit message: "Updated windows_upgrade.yaml"
19:34:55   > git rev-list --no-walk 6c9398251eebb87a3b5552807c3b468be9779500 # timeout=10
[Pipeline] script
[Pipeline] {
[Pipeline] fileExists
[Pipeline] echo
19:34:55  Project directory: windows-server-upgrade-latest
[Pipeline] }
[Pipeline] // script
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Create Venv and Install Dependencies)
[Pipeline] sh
19:34:55  Using Python interpreter: python3.12 (Python 3.12.15)
19:34:59  Requirement already satisfied: pip in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (23.2.1)
19:34:59  Collecting pip
19:34:59    Obtaining dependency information for pip from https://files.pythonhosted.org/packages/07/25/ee8c38ae72d66b844ce8eb9711ba905dba21ca1a8a0c960057c41cd23337/pip-26.3-py3-none-any.whl.metadata
19:34:59    Downloading pip-26.3-py3-none-any.whl.metadata (4.6 kB)
19:34:59  Downloading pip-26.3-py3-none-any.whl (2.0 MB)
19:34:59     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.0/2.0 MB 146.9 MB/s eta 0:00:00
19:34:59  Installing collected packages: pip
19:34:59    Attempting uninstall: pip
19:34:59      Found existing installation: pip 23.2.1
19:34:59      Uninstalling pip-23.2.1:
19:34:59        Successfully uninstalled pip-23.2.1
19:35:00  Successfully installed pip-26.3
19:35:00  Collecting ansible-core<2.20,>=2.17 (from -r requirements.txt (line 1))
19:35:00    Downloading ansible_core-2.19.15-py3-none-any.whl.metadata (7.7 kB)
19:35:00  Collecting pywinrm<0.6.0,>=0.5.0 (from pywinrm[credssp]<0.6.0,>=0.5.0->-r requirements.txt (line 2))
19:35:00    Downloading pywinrm-0.5.0-py3-none-any.whl.metadata (11 kB)
19:35:00  Collecting pyvmomi<9.0.0,>=8.0.3 (from -r requirements.txt (line 3))
19:35:00    Downloading pyvmomi-8.0.3.0.1.tar.gz (1.2 MB)
19:35:01       ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1.2/1.2 MB 227.7 MB/s  0:00:00
19:35:01    Installing build dependencies: started
19:35:02    Installing build dependencies: finished with status 'done'
19:35:02    Getting requirements to build wheel: started
19:35:03    Getting requirements to build wheel: finished with status 'done'
19:35:03    Preparing metadata (pyproject.toml): started
19:35:04    Preparing metadata (pyproject.toml): finished with status 'done'
19:35:04  Collecting requests<3.0,>=2.32 (from -r requirements.txt (line 4))
19:35:04    Downloading requests-2.34.2-py3-none-any.whl.metadata (4.8 kB)
19:35:04  Collecting openpyxl<4.0.0,>=3.1.5 (from -r requirements.txt (line 5))
19:35:04    Downloading openpyxl-3.1.5-py2.py3-none-any.whl.metadata (2.5 kB)
19:35:04  Collecting jinja2>=3.1.0 (from ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
19:35:04  Collecting PyYAML>=5.1 (from ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading pyyaml-6.0.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl.metadata (2.3 kB)
19:35:04  Collecting cryptography (from ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading cryptography-51.0.1-cp311-abi3-manylinux_2_34_x86_64.whl.metadata (4.5 kB)
19:35:04  Collecting packaging (from ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading packaging-26.4-py3-none-any.whl.metadata (3.5 kB)
19:35:04  Collecting resolvelib<2.0.0,>=0.5.3 (from ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading resolvelib-1.2.1-py3-none-any.whl.metadata (3.7 kB)
19:35:04  Collecting requests-ntlm>=1.1.0 (from pywinrm<0.6.0,>=0.5.0->pywinrm[credssp]<0.6.0,>=0.5.0->-r requirements.txt (line 2))
19:35:04    Downloading requests_ntlm-1.3.0-py3-none-any.whl.metadata (2.4 kB)
19:35:04  Collecting xmltodict (from pywinrm<0.6.0,>=0.5.0->pywinrm[credssp]<0.6.0,>=0.5.0->-r requirements.txt (line 2))
19:35:04    Downloading xmltodict-1.1.0-py3-none-any.whl.metadata (16 kB)
19:35:04  Collecting six>=1.7.3 (from pyvmomi<9.0.0,>=8.0.3->-r requirements.txt (line 3))
19:35:04    Downloading six-1.17.0-py2.py3-none-any.whl.metadata (1.7 kB)
19:35:04  Collecting charset_normalizer<4,>=2 (from requests<3.0,>=2.32->-r requirements.txt (line 4))
19:35:04    Downloading charset_normalizer-3.5.3-cp312-cp312-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl.metadata (43 kB)
19:35:04  Collecting idna<4,>=2.5 (from requests<3.0,>=2.32->-r requirements.txt (line 4))
19:35:04    Downloading idna-3.21-py3-none-any.whl.metadata (7.2 kB)
19:35:04  Collecting urllib3<3,>=1.26 (from requests<3.0,>=2.32->-r requirements.txt (line 4))
19:35:04    Downloading urllib3-2.8.0-py3-none-any.whl.metadata (7.4 kB)
19:35:04  Collecting certifi>=2023.5.7 (from requests<3.0,>=2.32->-r requirements.txt (line 4))
19:35:04    Downloading certifi-2026.11.20-py3-none-any.whl.metadata (2.5 kB)
19:35:04  Collecting et-xmlfile (from openpyxl<4.0.0,>=3.1.5->-r requirements.txt (line 5))
19:35:04    Downloading et_xmlfile-2.0.0-py3-none-any.whl.metadata (2.7 kB)
19:35:04  Collecting requests-credssp>=1.0.0 (from pywinrm[credssp]<0.6.0,>=0.5.0->-r requirements.txt (line 2))
19:35:04    Downloading requests_credssp-2.1.0-py3-none-any.whl.metadata (10 kB)
19:35:04  Collecting MarkupSafe>=2.0 (from jinja2>=3.1.0->ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading markupsafe-3.0.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl.metadata (2.7 kB)
19:35:04  Collecting pyspnego>=0.5.0 (from requests-credssp>=1.0.0->pywinrm[credssp]<0.6.0,>=0.5.0->-r requirements.txt (line 2))
19:35:04    Downloading pyspnego-0.13.0-py3-none-any.whl.metadata (4.6 kB)
19:35:04  Collecting cffi>=2.0.0 (from cryptography->ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading cffi-2.1.1-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.whl.metadata (2.5 kB)
19:35:04  Collecting pycparser (from cffi>=2.0.0->cryptography->ansible-core<2.20,>=2.17->-r requirements.txt (line 1))
19:35:04    Downloading pycparser-3.12-py3-none-any.whl.metadata (9.7 kB)
19:35:04  Downloading ansible_core-2.19.15-py3-none-any.whl (2.4 MB)
19:35:04     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.4/2.4 MB 195.0 MB/s  0:00:00
19:35:04  Downloading pywinrm-0.5.0-py3-none-any.whl (48 kB)
19:35:04  Downloading requests-2.34.2-py3-none-any.whl (73 kB)
19:35:04  Downloading openpyxl-3.1.5-py2.py3-none-any.whl (250 kB)
19:35:04  Downloading charset_normalizer-3.5.3-cp312-cp312-manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64.whl (257 kB)
19:35:04  Downloading idna-3.21-py3-none-any.whl (69 kB)
19:35:04  Downloading resolvelib-1.2.1-py3-none-any.whl (18 kB)
19:35:04  Downloading urllib3-2.8.0-py3-none-any.whl (135 kB)
19:35:04  Downloading certifi-2026.11.20-py3-none-any.whl (127 kB)
19:35:04  Downloading jinja2-3.1.6-py3-none-any.whl (134 kB)
19:35:04  Downloading markupsafe-3.0.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl (22 kB)
19:35:04  Downloading pyyaml-6.0.4-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl (849 kB)
19:35:04     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 849.2/849.2 kB 290.8 MB/s  0:00:00
19:35:04  Downloading requests_credssp-2.1.0-py3-none-any.whl (11 kB)
19:35:04  Downloading pyspnego-0.13.0-py3-none-any.whl (133 kB)
19:35:04  Downloading requests_ntlm-1.3.0-py3-none-any.whl (6.6 kB)
19:35:04  Downloading cryptography-51.0.1-cp311-abi3-manylinux_2_34_x86_64.whl (4.9 MB)
19:35:04     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.9/4.9 MB 248.1 MB/s  0:00:00
19:35:04  Downloading cffi-2.1.1-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.whl (221 kB)
19:35:04  Downloading six-1.17.0-py2.py3-none-any.whl (11 kB)
19:35:04  Downloading et_xmlfile-2.0.0-py3-none-any.whl (18 kB)
19:35:04  Downloading packaging-26.4-py3-none-any.whl (140 kB)
19:35:04  Downloading pycparser-3.12-py3-none-any.whl (62 kB)
19:35:04  Downloading xmltodict-1.1.0-py3-none-any.whl (14 kB)
19:35:05  Building wheels for collected packages: pyvmomi
19:35:05    Building wheel for pyvmomi (pyproject.toml): started
19:35:08    Building wheel for pyvmomi (pyproject.toml): finished with status 'done'
19:35:08    Created wheel for pyvmomi: filename=pyvmomi-8.0.3.0.1-py2.py3-none-any.whl size=1977953 sha256=49f861029f3089abf50b4fc839022dc9fbe3780238d00a9c21d8e1e9d06fa403
19:35:08    Stored in directory: /tmp/pip-ephem-wheel-cache-4bhhtdxf/wheels/46/02/dc/c090640442e4a4dd2d4e6b125da5f1827fd68ea7115627b366
19:35:08  Successfully built pyvmomi
19:35:08  Installing collected packages: xmltodict, urllib3, six, resolvelib, PyYAML, pycparser, packaging, MarkupSafe, idna, et-xmlfile, charset_normalizer, certifi, requests, pyvmomi, openpyxl, jinja2, cffi, cryptography, pyspnego, ansible-core, requests-ntlm, requests-credssp, pywinrm
19:35:11  
19:35:11  Successfully installed MarkupSafe-3.0.4 PyYAML-6.0.4 ansible-core-2.19.15 certifi-2026.11.20 cffi-2.1.1 charset_normalizer-3.5.3 cryptography-51.0.1 et-xmlfile-2.0.0 idna-3.21 jinja2-3.1.6 openpyxl-3.1.5 packaging-26.4 pycparser-3.12 pyspnego-0.13.0 pyvmomi-8.0.3.0.1 pywinrm-0.5.0 requests-2.34.2 requests-credssp-2.1.0 requests-ntlm-1.3.0 resolvelib-1.2.1 six-1.17.0 urllib3-2.8.0 xmltodict-1.1.0
19:35:11  Requirement already satisfied: ansible-core in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (2.19.15)
19:35:11  Requirement already satisfied: pyvmomi in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (8.0.3.0.1)
19:35:11  Requirement already satisfied: openpyxl in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (3.1.5)
19:35:11  Requirement already satisfied: requests in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (2.34.2)
19:35:11  Requirement already satisfied: packaging in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (26.4)
19:35:11  Requirement already satisfied: pywinrm[credssp] in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (0.5.0)
19:35:11  Requirement already satisfied: jinja2>=3.1.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from ansible-core) (3.1.6)
19:35:11  Requirement already satisfied: PyYAML>=5.1 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from ansible-core) (6.0.4)
19:35:11  Requirement already satisfied: cryptography in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from ansible-core) (51.0.1)
19:35:11  Requirement already satisfied: resolvelib<2.0.0,>=0.5.3 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from ansible-core) (1.2.1)
19:35:11  Requirement already satisfied: requests-ntlm>=1.1.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from pywinrm[credssp]) (1.3.0)
19:35:11  Requirement already satisfied: xmltodict in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from pywinrm[credssp]) (1.1.0)
19:35:11  Requirement already satisfied: requests-credssp>=1.0.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from pywinrm[credssp]) (2.1.0)
19:35:11  Requirement already satisfied: six>=1.7.3 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from pyvmomi) (1.17.0)
19:35:11  Requirement already satisfied: et-xmlfile in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from openpyxl) (2.0.0)
19:35:11  Requirement already satisfied: charset_normalizer<4,>=2 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from requests) (3.5.3)
19:35:11  Requirement already satisfied: idna<4,>=2.5 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from requests) (3.21)
19:35:11  Requirement already satisfied: urllib3<3,>=1.26 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from requests) (2.8.0)
19:35:11  Requirement already satisfied: certifi>=2023.5.7 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from requests) (2026.11.20)
19:35:11  Requirement already satisfied: MarkupSafe>=2.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from jinja2>=3.1.0->ansible-core) (3.0.4)
19:35:11  Requirement already satisfied: pyspnego>=0.5.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from requests-credssp>=1.0.0->pywinrm[credssp]) (0.13.0)
19:35:11  Requirement already satisfied: cffi>=2.0.0 in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from cryptography->ansible-core) (2.1.1)
19:35:11  Requirement already satisfied: pycparser in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages (from cffi>=2.0.0->cryptography->ansible-core) (3.12)
19:35:11  /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
19:35:11    from cryptography.hazmat.primitives.asymmetric.dsa import (
19:36:48  Starting galaxy collection install process
19:36:48  Process install dependency map
19:36:48  Starting collection install process
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/community-windows-3.3.0.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/community-windows-3.3.0-fr90vso6
19:36:48  Installing 'community.windows:3.3.0' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/community/windows'
19:36:48  community.windows:3.3.0 was installed successfully
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/ansible-windows-3.9.2.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/ansible-windows-3.9.2-h53sq8ha
19:36:48  Installing 'ansible.windows:3.9.2' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/ansible/windows'
19:36:48  ansible.windows:3.9.2 was installed successfully
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/community-vmware-7.0.0.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/community-vmware-7.0.0-0l22kdcw
19:36:48  Installing 'community.vmware:7.0.0' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/community/vmware'
19:36:48  community.vmware:7.0.0 was installed successfully
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/vmware-vmware-2.13.0.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/vmware-vmware-2.13.0-cfgw2x96
19:36:48  Installing 'vmware.vmware:2.13.0' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/vmware/vmware'
19:36:48  vmware.vmware:2.13.0 was installed successfully
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/community-general-14.1.0.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/community-general-14.1.0-1_6vptw2
19:36:48  Installing 'community.general:14.1.0' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/community/general'
19:36:48  community.general:14.1.0 was installed successfully
19:36:48  Downloading https://galaxy.ansible.com/api/v3/plugin/ansible/content/published/collections/artifacts/community-library_inventory_filtering_v1-1.1.5.tar.gz to /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/tmp/ansible-local-2265417o2g78_9k/tmppfw0i2jp/community-library_inventory_filtering_v1-1.1.5-_vdg9i96
19:36:48  Installing 'community.library_inventory_filtering_v1:1.1.5' to '/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections/community/library_inventory_filtering_v1'
19:36:48  community.library_inventory_filtering_v1:1.1.5 was installed successfully
19:36:48  No collection manifest found; installed default Windows/VMware collections.
19:36:48  No broken requirements found.
19:36:48  /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
19:36:48    from cryptography.hazmat.primitives.asymmetric.dsa import (
19:36:48  ansible-playbook [core 2.19.15]
19:36:48    config file = /var/lib/jenkins/jobs/htg_win_upgrade/workspace/windows-server-upgrade-latest/ansible.cfg
19:36:48    configured module search path = ['/home/jenkins/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
19:36:48    ansible python module location = /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible
19:36:48    ansible collection location = /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections
19:36:48    executable location = /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/bin/ansible-playbook
19:36:48    python version = 3.12.15 (main, Oct  1 2026, 00:00:00) [GCC 11.5.0 20240719 (Red Hat 11.5.0-14)] (/var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/bin/python)
19:36:48    jinja version = 3.1.6
19:36:48    pyyaml version = 6.0.4 (with libyaml v0.2.6)
19:36:48  /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
19:36:48    from cryptography.hazmat.primitives.asymmetric.dsa import (
19:36:48  
19:36:48  # /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/collections/ansible_collections
19:36:48  Collection                               Version
19:36:48  ---------------------------------------- -------
19:36:48  ansible.windows                          3.9.2  
19:36:48  community.general                        14.1.0 
19:36:48  community.library_inventory_filtering_v1 1.1.5  
19:36:48  community.vmware                         7.0.0  
19:36:48  community.windows                        3.3.0  
19:36:48  vmware.vmware                            2.13.0 
19:36:48  
19:36:48  # /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/ansible_collections
19:36:48  Collection                               Version
19:36:48  ---------------------------------------- -------
19:36:48  ansible._protomatter                     2.19.15
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Validate Request)
[Pipeline] sh
19:36:48  Change: CHG1234567
19:36:48  Requested servers: homscommsdv01, homscommsdv02, homscommsdv03, homscommsdv04
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Validate Inventory and Playbooks)
[Pipeline] withCredentials
19:36:48  Masking supported pattern matches of $VAULT_PASSWORD
[Pipeline] {
[Pipeline] sh
19:36:49  Validated exact inventory targets: homscommsdv01, homscommsdv02, homscommsdv03, homscommsdv04
19:36:49  /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
19:36:49    from cryptography.hazmat.primitives.asymmetric.dsa import (
19:36:49  
19:36:49  playbook: playbooks/03_upgrade.yml
[Pipeline] }
[Pipeline] // withCredentials
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Upgrade and Patch Servers in Parallel)
[Pipeline] withCredentials
19:36:50  Masking supported pattern matches of $VAULT_PASSWORD
[Pipeline] {
[Pipeline] sh
19:36:50  
19:36:50  ===== Starting Parallel Upgrade (linear strategy): homscommsdv01,homscommsdv02,homscommsdv03,homscommsdv04 | Change CHG1234567 =====
19:36:50  /var/lib/jenkins/jobs/htg_win_upgrade/workspace/.jenkins-runtime/venv/lib64/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
19:36:50    from cryptography.hazmat.primitives.asymmetric.dsa import (
19:36:50  
19:36:50  PLAY [Upgrade an approved Windows test server to Windows Server 2022] **********
19:36:50  
19:36:50  TASK [Skip host if not in active ****s_upgrade group] ************************
19:36:50  skipping: [homscommsdv01]
19:36:50  
19:36:50  TASK [Skip host if not in active ****s_upgrade group] ************************
19:36:50  skipping: [homscommsdv02]
19:36:50  
19:36:50  TASK [Skip host if not in active ****s_upgrade group] ************************
19:36:50  skipping: [homscommsdv03]
19:36:50  
19:36:50  TASK [Skip host if not in active ****s_upgrade group] ************************
19:36:50  skipping: [homscommsdv04]
19:36:50  
19:36:50  TASK [Require explicit upgrade authorization] **********************************
19:36:50  ok: [homscommsdv01] => {
19:36:50      "changed": false,
19:36:50      "msg": "All assertions passed"
19:36:50  }
19:36:50  ok: [homscommsdv02] => {
19:36:50      "changed": false,
19:36:50      "msg": "All assertions passed"
19:36:50  }
19:36:50  ok: [homscommsdv03] => {
19:36:50      "changed": false,
19:36:50      "msg": "All assertions passed"
19:36:50  }
19:36:50  ok: [homscommsdv04] => {
19:36:50      "changed": false,
19:36:50      "msg": "All assertions passed"
19:36:50  }
19:36:50  
19:36:50  TASK [Check target connectivity before upgrade] ********************************
19:36:58  ok: [homscommsdv03]
19:36:58  ok: [homscommsdv01]
19:36:58  ok: [homscommsdv04]
19:36:58  ok: [homscommsdv02]
19:36:58  
19:36:58  TASK [Record target connectivity status] ***************************************
19:36:58  ok: [homscommsdv01]
19:36:58  ok: [homscommsdv02]
19:36:58  ok: [homscommsdv03]
19:36:58  ok: [homscommsdv04]
19:36:58  
19:36:58  TASK [Record unreachable target outcome] ***************************************
19:36:58  skipping: [homscommsdv01]
19:36:58  skipping: [homscommsdv02]
19:36:58  skipping: [homscommsdv03]
19:36:58  skipping: [homscommsdv04]
19:36:58  
19:36:58  TASK [Display unreachable target reason] ***************************************
19:36:58  skipping: [homscommsdv01]
19:36:58  skipping: [homscommsdv03]
19:36:58  skipping: [homscommsdv02]
19:36:58  skipping: [homscommsdv04]
19:36:58  
19:36:58  TASK [Ensure controller report directory exists] *******************************
19:36:58  skipping: [homscommsdv01]
19:36:58  skipping: [homscommsdv03]
19:36:58  skipping: [homscommsdv02]
19:36:58  skipping: [homscommsdv04]
19:36:58  
19:36:58  TASK [Save unreachable target report on controller] ****************************
19:36:58  skipping: [homscommsdv01]
19:36:58  skipping: [homscommsdv03]
19:36:58  skipping: [homscommsdv02]
19:36:58  skipping: [homscommsdv04]
19:36:58  
19:36:58  TASK [Skip unreachable target for this play] ***********************************
19:36:58  skipping: [homscommsdv01]
19:36:58  
19:36:58  TASK [Skip unreachable target for this play] ***********************************
19:36:58  skipping: [homscommsdv02]
19:36:58  
19:36:58  TASK [Skip unreachable target for this play] ***********************************
19:36:58  skipping: [homscommsdv03]
19:36:58  
19:36:58  TASK [Skip unreachable target for this play] ***********************************
19:36:58  skipping: [homscommsdv04]
19:36:58  
19:36:58  TASK [Run final eligibility assessment] ****************************************
19:36:58  included: ****s_upgrade_assessment for homscommsdv01, homscommsdv04, homscommsdv02, homscommsdv03
19:36:58  
19:36:58  TASK [****s_upgrade_assessment : Ensure local report directory exists] *******
19:37:00  ok: [homscommsdv04 -> localhost]
19:37:00  ok: [homscommsdv01 -> localhost]
19:37:00  ok: [homscommsdv02 -> localhost]
19:37:00  ok: [homscommsdv03 -> localhost]
19:37:00  
19:37:00  TASK [****s_upgrade_assessment : Create upgrade working directories] *********
19:37:18  changed: [homscommsdv01] => (item=C:\WindowsUpgrade)
19:37:18  changed: [homscommsdv02] => (item=C:\WindowsUpgrade)
19:37:18  changed: [homscommsdv01] => (item=C:\WindowsUpgrade\Assessment)
19:37:18  changed: [homscommsdv02] => (item=C:\WindowsUpgrade\Assessment)
19:37:18  changed: [homscommsdv02] => (item=C:\WindowsUpgrade\Logs)
19:37:18  changed: [homscommsdv01] => (item=C:\WindowsUpgrade\Logs)
19:37:18  changed: [homscommsdv02] => (item=C:\WindowsUpgrade\Status)
19:37:20  changed: [homscommsdv01] => (item=C:\WindowsUpgrade\Status)
19:37:38  changed: [homscommsdv03] => (item=C:\WindowsUpgrade)
19:37:38  changed: [homscommsdv04] => (item=C:\WindowsUpgrade)
19:37:38  changed: [homscommsdv03] => (item=C:\WindowsUpgrade\Assessment)
19:37:38  changed: [homscommsdv04] => (item=C:\WindowsUpgrade\Assessment)
19:37:38  changed: [homscommsdv03] => (item=C:\WindowsUpgrade\Logs)
19:37:38  changed: [homscommsdv04] => (item=C:\WindowsUpgrade\Logs)
19:37:38  changed: [homscommsdv03] => (item=C:\WindowsUpgrade\Status)
19:37:38  changed: [homscommsdv04] => (item=C:\WindowsUpgrade\Status)
19:37:38  
19:37:38  TASK [****s_upgrade_assessment : Detect pending reboot before assessment] ****
19:37:45  ok: [homscommsdv04]
19:37:45  ok: [homscommsdv03]
19:37:45  ok: [homscommsdv02]
19:37:45  ok: [homscommsdv01]
19:37:45  
19:37:45  TASK [****s_upgrade_assessment : Parse pending reboot result] ****************
19:37:45  ok: [homscommsdv01]
19:37:45  ok: [homscommsdv02]
19:37:45  ok: [homscommsdv04]
19:37:45  ok: [homscommsdv03]
19:37:45  
19:37:45  TASK [****s_upgrade_assessment : Block if reboot required but not authorized] ***
19:37:45  ok: [homscommsdv01] => {
19:37:45      "changed": false,
19:37:45      "msg": "All assertions passed"
19:37:45  }
19:37:45  ok: [homscommsdv02] => {
19:37:45      "changed": false,
19:37:45      "msg": "All assertions passed"
19:37:45  }
19:37:45  ok: [homscommsdv03] => {
19:37:45      "changed": false,
19:37:45      "msg": "All assertions passed"
19:37:45  }
19:37:45  ok: [homscommsdv04] => {
19:37:45      "changed": false,
19:37:45      "msg": "All assertions passed"
19:37:45  }
19:37:45  
19:37:45  TASK [****s_upgrade_assessment : Reboot server once if pending reboot is detected] ***
19:40:06  skipping: [homscommsdv03]
19:40:06  changed: [homscommsdv01]
19:40:06  changed: [homscommsdv04]
19:40:06  changed: [homscommsdv02]
19:40:06  
19:40:06  TASK [****s_upgrade_assessment : Wait for Windows WinRM to become available] ***
19:40:38  skipping: [homscommsdv03]
19:40:38  ok: [homscommsdv04]
19:40:38  ok: [homscommsdv01]
19:40:38  ok: [homscommsdv02]
19:40:38  
19:40:38  TASK [****s_upgrade_assessment : Execute mandatory assessment and write Assessment JSON] ***
19:40:50  ok: [homscommsdv01]
19:40:50  ok: [homscommsdv03]
19:40:50  ok: [homscommsdv04]
19:40:50  ok: [homscommsdv02]
19:40:50  
19:40:50  TASK [****s_upgrade_assessment : Parse assessment JSON] **********************
19:40:50  ok: [homscommsdv01]
19:40:50  ok: [homscommsdv02]
19:40:50  ok: [homscommsdv03]
19:40:50  ok: [homscommsdv04]
19:40:50  
19:40:50  TASK [****s_upgrade_assessment : Fetch assessment evidence to controller] ****
19:41:05  changed: [homscommsdv03]
19:41:05  changed: [homscommsdv01]
19:41:05  changed: [homscommsdv04]
19:41:05  changed: [homscommsdv02]
19:41:05  
19:41:05  TASK [****s_upgrade_assessment : Print assessment status and blockers] *******
19:41:05  ok: [homscommsdv01] => {
19:41:05      "msg": {
19:41:05          "blockers": [
19:41:05              "System drive free space 18.23 GB below minimum 25 GB"
19:41:05          ],
19:41:05          "host": "homscommsdv01",
19:41:05          "report": "/var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/assessment/homscommsdv01-assessment.json",
19:41:05          "status": "FAIL"
19:41:05      }
19:41:05  }
19:41:05  ok: [homscommsdv04] => {
19:41:05      "msg": {
19:41:05          "blockers": [],
19:41:05          "host": "homscommsdv04",
19:41:05          "report": "/var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/assessment/homscommsdv04-assessment.json",
19:41:05          "status": "PASS"
19:41:05      }
19:41:05  }
19:41:05  ok: [homscommsdv02] => {
19:41:05      "msg": {
19:41:05          "blockers": [],
19:41:05          "host": "homscommsdv02",
19:41:05          "report": "/var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/assessment/homscommsdv02-assessment.json",
19:41:05          "status": "PASS"
19:41:05      }
19:41:05  }
19:41:05  ok: [homscommsdv03] => {
19:41:05      "msg": {
19:41:05          "blockers": [
19:41:05              "System drive free space 12.97 GB below minimum 25 GB"
19:41:05          ],
19:41:05          "host": "homscommsdv03",
19:41:05          "report": "/var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/assessment/homscommsdv03-assessment.json",
19:41:05          "status": "FAIL"
19:41:05      }
19:41:05  }
19:41:05  
19:41:05  TASK [****s_upgrade_assessment : Fail this host if assessment did not pass] ***
19:41:05  [ERROR]: Task failed: Action failed: Assessment failed: System drive free space 18.23 GB below minimum 25 GB
19:41:05  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/roles/****s_upgrade_assessment/tasks/main.yml:76:3
19:41:05  
19:41:05  74       report: "{{ upgrade_report_directory }}/{{ inventory_hostname }}-assessment.json"
19:41:05  75
19:41:05  76 - name: Fail this host if assessment did not pass
19:41:05       ^ column 3
19:41:05  
19:41:05  fatal: [homscommsdv01]: FAILED! => {
19:41:05      "assertion": "assessment_data.Status == 'PASS'",
19:41:05      "changed": false,
19:41:05      "evaluated_to": false,
19:41:05      "msg": "Assessment failed: System drive free space 18.23 GB below minimum 25 GB"
19:41:05  }
19:41:05  ok: [homscommsdv04] => {
19:41:05      "changed": false,
19:41:05      "msg": "All assertions passed"
19:41:05  }
19:41:05  ok: [homscommsdv02] => {
19:41:05      "changed": false,
19:41:05      "msg": "All assertions passed"
19:41:05  }
19:41:05  [ERROR]: Task failed: Action failed: Assessment failed: System drive free space 12.97 GB below minimum 25 GB
19:41:05  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/roles/****s_upgrade_assessment/tasks/main.yml:76:3
19:41:05  
19:41:05  74       report: "{{ upgrade_report_directory }}/{{ inventory_hostname }}-assessment.json"
19:41:05  75
19:41:05  76 - name: Fail this host if assessment did not pass
19:41:05       ^ column 3
19:41:05  
19:41:05  fatal: [homscommsdv03]: FAILED! => {
19:41:05      "assertion": "assessment_data.Status == 'PASS'",
19:41:05      "changed": false,
19:41:05      "evaluated_to": false,
19:41:05      "msg": "Assessment failed: System drive free space 12.97 GB below minimum 25 GB"
19:41:05  }
19:41:05  
19:41:05  TASK [Resolve VM information from VCCombined workbook] *************************
19:41:05  included: ****s_upgrade_vm_discovery for homscommsdv02, homscommsdv04
19:41:05  
19:41:05  TASK [****s_upgrade_vm_discovery : Validate VCCombined discovery configuration] ***
19:41:05  ok: [homscommsdv04] => {
19:41:05      "changed": false,
19:41:05      "msg": "All assertions passed"
19:41:05  }
19:41:05  ok: [homscommsdv02] => {
19:41:05      "changed": false,
19:41:05      "msg": "All assertions passed"
19:41:05  }
19:41:05  
19:41:05  TASK [****s_upgrade_vm_discovery : Display effective VM discovery configuration] ***
19:41:05  ok: [homscommsdv02] => {
19:41:05      "msg": [
19:41:05          "Host: homscommsdv02",
19:41:05          "Role: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/roles/****s_upgrade_vm_discovery",
19:41:05          "DFS: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx",
19:41:05          "Staging: C:\\WindowsUpgrade\\VCCombined_Latest.xlsx",
19:41:05          "Working directory: C:\\WindowsUpgrade"
19:41:05      ]
19:41:05  }
19:41:05  ok: [homscommsdv04] => {
19:41:05      "msg": [
19:41:05          "Host: homscommsdv04",
19:41:05          "Role: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/roles/****s_upgrade_vm_discovery",
19:41:05          "DFS: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx",
19:41:05          "Staging: C:\\WindowsUpgrade\\VCCombined_Latest.xlsx",
19:41:05          "Working directory: C:\\WindowsUpgrade"
19:41:05      ]
19:41:05  }
19:41:05  
19:41:05  TASK [****s_upgrade_vm_discovery : Set controller workbook paths] ************
19:41:05  ok: [homscommsdv02]
19:41:05  ok: [homscommsdv04]
19:41:05  
19:41:05  TASK [****s_upgrade_vm_discovery : Inspect DFS workbook and calculate its current fingerprint] ***
19:41:13  [ERROR]: Task failed: Module failed: Unknown error.
19:41:13  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/roles/****s_upgrade_vm_discovery/tasks/main.yml:28:3
19:41:13  
19:41:13  26     vcenter_inventory_controller_path: "{{ playbook_dir }}/../reports/vcenter_inventory/VCCombined_Latest.xlsx"
19:41:13  27
19:41:13  28 - name: Inspect DFS workbook and calculate its current fingerprint
19:41:13       ^ column 3
19:41:13  
19:41:13  fatal: [homscommsdv02]: FAILED! => {"changed": true, "debug": [], "error": [{"category_info": {"activity": "", "category": "OperationStopped", "category_id": 14, "reason": "RuntimeException", "target_name": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx", "target_type": "String"}, "error_details": null, "exception": {"help_link": null, "hresult": -2146233087, "inner_exception": null, "message": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx", "source": null, "type": "System.Management.Automation.RuntimeException"}, "fully_qualified_error_id": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx", "output": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx\r\nAt line:5 char:5\r\n+     throw \"VCCombined workbook is not accessible: $SourcePath\"\r\n+     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\r\n    + CategoryInfo          : OperationStopped: (VCCombined work...ned_Latest.xlsx:String) [], RuntimeException\r\n    + FullyQualifiedErrorId : VCCombined workbook is not accessible: \r\n\\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx\r\n \r\n", "pipeline_iteration_info": [], "script_stack_trace": "at <ScriptBlock>, <No file>: line 5", "target_object": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx"}], "host_err": "", "host_out": "", "information": [], "msg": "Task failed: Module failed: Unknown error.", "output": [], "result": {}, "verbose": [], "warning": []}
19:41:13  
19:41:13  TASK [Wait for target recovery] ************************************************
19:41:21  ok: [homscommsdv01]
19:41:21  ok: [homscommsdv04]
19:41:21  ok: [homscommsdv03]
19:41:21  ok: [homscommsdv02]
19:41:21  
19:41:21  TASK [Display failed task details] *********************************************
19:41:21  [WARNING]: Encountered 1 template error.
19:41:21  error 1 - 'ansible_failed_result' is undefined
19:41:21  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:197:18
19:41:21  
19:41:21  195         - name: Display failed task details
19:41:21  196           ansible.builtin.debug:
19:41:21  197             var: ansible_failed_result
19:41:21                       ^ column 18
19:41:21  
19:41:21  ok: [homscommsdv01] => {
19:41:21      "ansible_failed_result": {
19:41:21          "assertion": "assessment_data.Status == 'PASS'",
19:41:21          "changed": false,
19:41:21          "evaluated_to": false,
19:41:21          "exception": "(traceback unavailable)",
19:41:21          "failed": true,
19:41:21          "msg": "Assessment failed: System drive free space 18.23 GB below minimum 25 GB"
19:41:21      }
19:41:21  }
19:41:21  ok: [homscommsdv03] => {
19:41:21      "ansible_failed_result": {
19:41:21          "assertion": "assessment_data.Status == 'PASS'",
19:41:21          "changed": false,
19:41:21          "evaluated_to": false,
19:41:21          "exception": "(traceback unavailable)",
19:41:21          "failed": true,
19:41:21          "msg": "Assessment failed: System drive free space 12.97 GB below minimum 25 GB"
19:41:21      }
19:41:21  }
19:41:21  ok: [homscommsdv02] => {
19:41:21      "ansible_failed_result": {
19:41:21          "changed": true,
19:41:21          "debug": [],
19:41:21          "error": [
19:41:21              {
19:41:21                  "category_info": {
19:41:21                      "activity": "",
19:41:21                      "category": "OperationStopped",
19:41:21                      "category_id": 14,
19:41:21                      "reason": "RuntimeException",
19:41:21                      "target_name": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx",
19:41:21                      "target_type": "String"
19:41:21                  },
19:41:21                  "error_details": null,
19:41:21                  "exception": {
19:41:21                      "help_link": null,
19:41:21                      "hresult": -2146233087,
19:41:21                      "inner_exception": null,
19:41:21                      "message": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx",
19:41:21                      "source": null,
19:41:21                      "type": "System.Management.Automation.RuntimeException"
19:41:21                  },
19:41:21                  "fully_qualified_error_id": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx",
19:41:21                  "output": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx\r\nAt line:5 char:5\r\n+     throw \"VCCombined workbook is not accessible: $SourcePath\"\r\n+     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~\r\n    + CategoryInfo          : OperationStopped: (VCCombined work...ned_Latest.xlsx:String) [], RuntimeException\r\n    + FullyQualifiedErrorId : VCCombined workbook is not accessible: \r\n\\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx\r\n \r\n",
19:41:21                  "pipeline_iteration_info": [],
19:41:21                  "script_stack_trace": "at <ScriptBlock>, <No file>: line 5",
19:41:21                  "target_object": "VCCombined workbook is not accessible: \\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx"
19:41:21              }
19:41:21          ],
19:41:21          "exception": "(traceback unavailable)",
19:41:21          "failed": true,
19:41:21          "host_err": "",
19:41:21          "host_out": "",
19:41:21          "information": [],
19:41:21          "invocation": {
19:41:21              "module_args": {
19:41:21                  "arguments": null,
19:41:21                  "chdir": null,
19:41:21                  "creates": null,
19:41:21                  "depth": 2,
19:41:21                  "error_action": "continue",
19:41:21                  "executable": null,
19:41:21                  "parameters": {
19:41:21                      "SourcePath": "\\\\dfs01\\appl\\WindowsEng\\VMWare\\VCCombined\\VCCombined_Latest.xlsx"
19:41:21                  },
19:41:21                  "path": null,
19:41:21                  "remote_src": false,
19:41:21                  "removes": null,
19:41:21                  "script": "param([Parameter(Mandatory = $true)][string]$SourcePath)\n$ErrorActionPreference = 'Stop'\n$timer = [System.Diagnostics.Stopwatch]::StartNew()\nif (-not (Test-Path -LiteralPath $SourcePath -PathType Leaf)) {\n    throw \"VCCombined workbook is not accessible: $SourcePath\"\n}\n$before = Get-Item -LiteralPath $SourcePath\n$size = $before.Length\n$modified = $before.LastWriteTimeUtc.Ticks\n$hash = (Get-FileHash -LiteralPath $SourcePath -Algorithm SHA256).Hash\n$after = Get-Item -LiteralPath $SourcePath\nif ($size -ne $after.Length -or $modified -ne $after.LastWriteTimeUtc.Ticks) {\n    throw 'DFS workbook changed during fingerprinting. Retry discovery.'\n}\n$timer.Stop()\n$Ansible.Result = @{\n    source_path = $after.FullName\n    source_size = $size\n    source_last_write_utc = $after.LastWriteTimeUtc.ToString('o')\n    source_sha256 = $hash.ToLowerInvariant()\n    fingerprint_seconds = [math]::Round($timer.Elapsed.TotalSeconds, 2)\n}\n$Ansible.Changed = $false\n",
19:41:21                  "sensitive_parameters": null
19:41:21              }
19:41:21          },
19:41:21          "msg": "Task failed: Module failed: Unknown error.",
19:41:21          "output": [],
19:41:21          "result": {},
19:41:21          "verbose": [],
19:41:21          "warning": []
19:41:21      }
19:41:21  }
19:41:21  ok: [homscommsdv04] => {
19:41:21      "ansible_failed_result": "<< error 1 - 'ansible_failed_result' is undefined >>"
19:41:21  }
19:41:21  
19:41:21  TASK [Capture failed task name] ************************************************
19:41:21  ok: [homscommsdv01]
19:41:21  ok: [homscommsdv02]
19:41:21  ok: [homscommsdv03]
19:41:21  ok: [homscommsdv04]
19:41:21  
19:41:21  TASK [Capture detailed failure reason] *****************************************
19:41:21  ok: [homscommsdv01]
19:41:21  ok: [homscommsdv02]
19:41:21  [ERROR]: Task failed: Finalization of task args for 'ansible.builtin.set_fact' failed: Error while resolving value for 'upgrade_failure_reason': 'ansible_failed_result' is undefined
19:41:21  
19:41:21  Task failed.
19:41:21  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:207:11
19:41:21  
19:41:21  205               }}
19:41:21  206
19:41:21  207         - name: Capture detailed failure reason
19:41:21                ^ column 11
19:41:21  
19:41:21  <<< caused by >>>
19:41:21  
19:41:21  Finalization of task args for 'ansible.builtin.set_fact' failed.
19:41:21  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:208:11
19:41:21  
19:41:21  206
19:41:21  207         - name: Capture detailed failure reason
19:41:21  208           ansible.builtin.set_fact:
19:41:21                ^ column 11
19:41:21  
19:41:21  <<< caused by >>>
19:41:21  
19:41:21  Error while resolving value for 'upgrade_failure_reason': 'ansible_failed_result' is undefined
19:41:21  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:209:37
19:41:21  
19:41:21  207         - name: Capture detailed failure reason
19:41:21  208           ansible.builtin.set_fact:
19:41:21  209             upgrade_failure_reason: >-
19:41:21                                          ^ column 37
19:41:21  
19:41:21  fatal: [homscommsdv04]: FAILED! => {"changed": false, "msg": "Task failed: Finalization of task args for 'ansible.builtin.set_fact' failed: Error while resolving value for 'upgrade_failure_reason': 'ansible_failed_result' is undefined"}
19:41:21  ok: [homscommsdv03]
19:41:21  
19:41:21  TASK [Display failure summary] *************************************************
19:41:21  ok: [homscommsdv01] => {
19:41:21      "msg": [
19:41:21          "Failed Task : Fail this host if assessment did not pass",
19:41:21          "Reason      : Assessment failed: System drive free space 18.23 GB below minimum 25 GB"
19:41:21      ]
19:41:21  }
19:41:21  ok: [homscommsdv02] => {
19:41:21      "msg": [
19:41:21          "Failed Task : Inspect DFS workbook and calculate its current fingerprint",
19:41:21          "Reason      : Task failed: Module failed: Unknown error."
19:41:21      ]
19:41:21  }
19:41:21  ok: [homscommsdv03] => {
19:41:21      "msg": [
19:41:21          "Failed Task : Fail this host if assessment did not pass",
19:41:21          "Reason      : Assessment failed: System drive free space 12.97 GB below minimum 25 GB"
19:41:21      ]
19:41:21  }
19:41:21  
19:41:21  TASK [Set workflow status failed] **********************************************
19:41:21  ok: [homscommsdv02]
19:41:21  ok: [homscommsdv01]
19:41:21  ok: [homscommsdv03]
19:41:21  
19:41:21  TASK [Send failure report] *****************************************************
19:41:21  included: ****s_upgrade_reporting for homscommsdv01, homscommsdv02, homscommsdv03
19:41:21  
19:41:21  TASK [****s_upgrade_reporting : Ensure local report directory exists] ********
19:41:21  ok: [homscommsdv02 -> localhost]
19:41:21  ok: [homscommsdv01 -> localhost]
19:41:21  ok: [homscommsdv03 -> localhost]
19:41:21  
19:41:21  TASK [****s_upgrade_reporting : Build report data] ***************************
19:41:21  ok: [homscommsdv01]
19:41:21  ok: [homscommsdv02]
19:41:21  ok: [homscommsdv03]
19:41:21  
19:41:21  TASK [****s_upgrade_reporting : Build final upgrade report] ******************
19:41:23  changed: [homscommsdv01 -> localhost]
19:41:23  changed: [homscommsdv02 -> localhost]
19:41:23  changed: [homscommsdv03 -> localhost]
19:41:23  
19:41:23  TASK [****s_upgrade_reporting : Package available Windows Setup and workflow logs] ***
19:41:32  changed: [homscommsdv03]
19:41:32  changed: [homscommsdv01]
19:41:32  changed: [homscommsdv02]
19:41:32  
19:41:32  TASK [****s_upgrade_reporting : Fetch Windows upgrade evidence archive] ******
19:41:42  changed: [homscommsdv01]
19:41:42  changed: [homscommsdv03]
19:41:42  changed: [homscommsdv02]
19:41:42  
19:41:42  TASK [****s_upgrade_reporting : Set email attachments] ***********************
19:41:42  ok: [homscommsdv01]
19:41:42  ok: [homscommsdv02]
19:41:42  ok: [homscommsdv03]
19:41:42  
19:41:42  TASK [****s_upgrade_reporting : Email report from Ansible when SMTP notification is enabled] ***
19:41:43  ok: [homscommsdv02 -> localhost]
19:41:43  ok: [homscommsdv03 -> localhost]
19:41:43  ok: [homscommsdv01 -> localhost]
19:41:43  
19:41:43  TASK [****s_upgrade_reporting : Display report information] ******************
19:41:43  ok: [homscommsdv02] => {
19:41:43      "msg": [
19:41:43          "Upgrade Status : FAILED",
19:41:43          "JSON Report    : /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/homscommsdv02-final.json",
19:41:43          "Evidence ZIP   : homscommsdv02-****s-upgrade-evidence.zip"
19:41:43      ]
19:41:43  }
19:41:43  ok: [homscommsdv03] => {
19:41:43      "msg": [
19:41:43          "Upgrade Status : FAILED",
19:41:43          "JSON Report    : /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/homscommsdv03-final.json",
19:41:43          "Evidence ZIP   : homscommsdv03-****s-upgrade-evidence.zip"
19:41:43      ]
19:41:43  }
19:41:43  ok: [homscommsdv01] => {
19:41:43      "msg": [
19:41:43          "Upgrade Status : FAILED",
19:41:43          "JSON Report    : /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/../reports/homscommsdv01-final.json",
19:41:43          "Evidence ZIP   : homscommsdv01-****s-upgrade-evidence.zip"
19:41:43      ]
19:41:43  }
19:41:43  
19:41:43  TASK [Fail workflow] ***********************************************************
19:41:43  [ERROR]: Task failed: Action failed: Workflow failed.
19:41:43  
19:41:43  Task:
19:41:43  Inspect DFS workbook and calculate its current fingerprint
19:41:43  
19:41:43  Reason:
19:41:43  Task failed: Module failed: Unknown error.
19:41:43  
19:41:43  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:241:11
19:41:43  
19:41:43  239             collect_evidence_archive: true
19:41:43  240
19:41:43  241         - name: Fail workflow
19:41:43                ^ column 11
19:41:43  
19:41:43  fatal: [homscommsdv02]: FAILED! => {"changed": false, "msg": "Workflow failed.\n\nTask:\nInspect DFS workbook and calculate its current fingerprint\n\nReason:\nTask failed: Module failed: Unknown error.\n"}
19:41:43  [ERROR]: Task failed: Action failed: Workflow failed.
19:41:43  
19:41:43  Task:
19:41:43  Fail this host if assessment did not pass
19:41:43  
19:41:43  Reason:
19:41:43  Assessment failed: System drive free space 12.97 GB below minimum 25 GB
19:41:43  
19:41:43  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:241:11
19:41:43  
19:41:43  239             collect_evidence_archive: true
19:41:43  240
19:41:43  241         - name: Fail workflow
19:41:43                ^ column 11
19:41:43  
19:41:43  fatal: [homscommsdv03]: FAILED! => {"changed": false, "msg": "Workflow failed.\n\nTask:\nFail this host if assessment did not pass\n\nReason:\nAssessment failed: System drive free space 12.97 GB below minimum 25 GB\n"}
19:41:43  [ERROR]: Task failed: Action failed: Workflow failed.
19:41:43  
19:41:43  Task:
19:41:43  Fail this host if assessment did not pass
19:41:43  
19:41:43  Reason:
19:41:43  Assessment failed: System drive free space 18.23 GB below minimum 25 GB
19:41:43  
19:41:43  Origin: /var/lib/jenkins/jobs/htg_win_upgrade/workspace/****s-server-upgrade-latest/playbooks/03_upgrade.yml:241:11
19:41:43  
19:41:43  239             collect_evidence_archive: true
19:41:43  240
19:41:43  241         - name: Fail workflow
19:41:43                ^ column 11
19:41:43  
19:41:43  fatal: [homscommsdv01]: FAILED! => {"changed": false, "msg": "Workflow failed.\n\nTask:\nFail this host if assessment did not pass\n\nReason:\nAssessment failed: System drive free space 18.23 GB below minimum 25 GB\n"}
19:41:43  
19:41:43  TASK [Dismount ISO and clean up WindowsUpgrade staging folder on target] *******
19:41:51  changed: [homscommsdv04]
19:41:51  changed: [homscommsdv01]
19:41:51  changed: [homscommsdv03]
19:41:51  changed: [homscommsdv02]
19:41:51  
19:41:51  TASK [Display workflow summary] ************************************************
19:41:51  ok: [homscommsdv01] => {
19:41:51      "msg": [
19:41:51          "Status      : FAILED",
19:41:51          "Failed Task : Fail this host if assessment did not pass",
19:41:51          "Reason      : Assessment failed: System drive free space 18.23 GB below minimum 25 GB"
19:41:51      ]
19:41:51  }
19:41:51  ok: [homscommsdv02] => {
19:41:51      "msg": [
19:41:51          "Status      : FAILED",
19:41:51          "Failed Task : Inspect DFS workbook and calculate its current fingerprint",
19:41:51          "Reason      : Task failed: Module failed: Unknown error."
19:41:51      ]
19:41:51  }
19:41:51  ok: [homscommsdv04] => {
19:41:51      "msg": [
19:41:51          "Status      : UNKNOWN",
19:41:51          "Failed Task : Unknown Task",
19:41:51          "Reason      : N/A"
19:41:51      ]
19:41:51  }
19:41:51  ok: [homscommsdv03] => {
19:41:51      "msg": [
19:41:51          "Status      : FAILED",
19:41:51          "Failed Task : Fail this host if assessment did not pass",
19:41:51          "Reason      : Assessment failed: System drive free space 12.97 GB below minimum 25 GB"
19:41:51      ]
19:41:51  }
19:41:51  
19:41:51  PLAY RECAP *********************************************************************
19:41:51  homscommsdv01              : ok=32   changed=7    unreachable=0    failed=1    skipped=4    rescued=1    ignored=0   
19:41:51  homscommsdv02              : ok=37   changed=7    unreachable=0    failed=1    skipped=4    rescued=1    ignored=0   
19:41:51  homscommsdv03              : ok=30   changed=6    unreachable=0    failed=1    skipped=6    rescued=1    ignored=0   
19:41:51  homscommsdv04              : ok=25   changed=4    unreachable=0    failed=1    skipped=4    rescued=0    ignored=0   
19:41:51  
19:41:51  Batch upgrade failed in playbooks/03_upgrade.yml.
[Pipeline] }
[Pipeline] // withCredentials
[Pipeline] }
[Pipeline] // stage
[Pipeline] stage
[Pipeline] { (Declarative: Post Actions)
[Pipeline] script
[Pipeline] {
[Pipeline] dir
19:41:51  Running in /var/lib/jenkins/jobs/htg_win_upgrade/workspace/windows-server-upgrade-latest
[Pipeline] {
[Pipeline] archiveArtifacts
19:41:51  Archiving artifacts
[Pipeline] }
[Pipeline] // dir
[Pipeline] }
[Pipeline] // script
[Pipeline] echo
19:41:51  Workflow failed. Review the failed task and reports before rerunning.
[Pipeline] sh
[Pipeline] }
[Pipeline] // stage
[Pipeline] }
[Pipeline] // timestamps
[Pipeline] }
[Pipeline] // timeout
[Pipeline] }
[Pipeline] // withEnv
[Pipeline] }
[Pipeline] // node
[Pipeline] End of Pipeline
ERROR: script returned exit code 2
Finished: FAILURE
