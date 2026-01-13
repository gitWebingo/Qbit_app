import 'package:flutter/material.dart';

class QuizRepository {
  static const Map<String, List<Map<String, dynamic>>> categoriesData = {
    // ===== TECH CATEGORIES =====
    'Linux': [
      {
        'question': 'Which command is used to list files in a directory?',
        'options': ['ls', 'cd', 'mkdir', 'rm'],
        'correctAnswer': 0,
        'explanation':
            '\'ls\' stands for list, and it is used to display the contents of a directory.',
      },
      {
        'question': 'What is the command to create a new directory?',
        'options': ['mkdir', 'rmdir', 'ls', 'cp'],
        'correctAnswer': 0,
        'explanation':
            '\'mkdir\' (Make Directory) is used to create a new folder.',
      },
      {
        'question': 'Which command is used to change file permissions?',
        'options': ['chown', 'chmod', 'chgrp', 'chperm'],
        'correctAnswer': 1,
        'explanation':
            '\'chmod\' (change mode) is used to change the access permissions of files and directories.',
      },
      {
        'question': 'What does the "grep" command do?',
        'options': [
          'Copy files',
          'Search text patterns',
          'Move files',
          'Delete files'
        ],
        'correctAnswer': 1,
        'explanation':
            '\'grep\' searches for patterns in files and returns matching lines.',
      },
      {
        'question': 'Which command displays the current working directory?',
        'options': ['cd', 'pwd', 'dir', 'path'],
        'correctAnswer': 1,
        'explanation':
            '\'pwd\' (print working directory) shows the full path of the current directory.',
      },
      {
        'question': 'What is the root user\'s home directory in Linux?',
        'options': ['/home/root', '/root', '/usr/root', '/var/root'],
        'correctAnswer': 1,
        'explanation':
            'The root user\'s home directory is /root, not /home/root.',
      },
      {
        'question': 'Which command is used to copy files in Linux?',
        'options': ['mv', 'cp', 'copy', 'paste'],
        'correctAnswer': 1,
        'explanation': '\'cp\' (copy) is used to copy files and directories.',
      },
      {
        'question': 'What does the "cat" command do?',
        'options': [
          'Create files',
          'Display file contents',
          'Delete files',
          'Rename files'
        ],
        'correctAnswer': 1,
        'explanation': '\'cat\' (concatenate) displays the contents of a file.',
      },
      {
        'question': 'Which command is used to remove a file?',
        'options': ['del', 'rm', 'remove', 'erase'],
        'correctAnswer': 1,
        'explanation': '\'rm\' (remove) is used to delete files in Linux.',
      },
      {
        'question': 'What is the default shell in most Linux distributions?',
        'options': ['zsh', 'fish', 'bash', 'csh'],
        'correctAnswer': 2,
        'explanation':
            'Bash (Bourne Again Shell) is the default shell in most Linux distributions.',
      },
      {
        'question': 'Which command shows running processes?',
        'options': ['ps', 'top', 'both ps and top', 'proc'],
        'correctAnswer': 2,
        'explanation':
            'Both \'ps\' and \'top\' can show running processes in different formats.',
      },
      {
        'question': 'What does "sudo" stand for?',
        'options': [
          'Super User Do',
          'Switch User Do',
          'System User Domain',
          'Super User Domain'
        ],
        'correctAnswer': 0,
        'explanation':
            '\'sudo\' stands for Super User Do, allowing users to run commands with elevated privileges.',
      },
      {
        'question': 'Which file contains user account information?',
        'options': ['/etc/passwd', '/etc/users', '/etc/accounts', '/etc/login'],
        'correctAnswer': 0,
        'explanation':
            '/etc/passwd contains user account information in Linux.',
      },
      {
        'question': 'What command is used to find files?',
        'options': ['search', 'find', 'locate', 'both find and locate'],
        'correctAnswer': 3,
        'explanation':
            'Both \'find\' and \'locate\' can be used to find files, with different methods.',
      },
      {
        'question': 'Which command shows disk usage?',
        'options': ['du', 'df', 'both du and df', 'disk'],
        'correctAnswer': 2,
        'explanation':
            '\'du\' shows directory space usage and \'df\' shows filesystem disk space.',
      },
    ],

    'DevOps': [
      {
        'question': 'What does CI/CD stand for?',
        'options': [
          'Code Integration/Code Deployment',
          'Continuous Integration/Continuous Delivery',
          'Complete Integration/Complete Delivery',
          'Central Integration/Central Deployment'
        ],
        'correctAnswer': 1,
        'explanation':
            'CI/CD stands for Continuous Integration and Continuous Delivery/Deployment.',
      },
      {
        'question': 'Which tool is commonly used for infrastructure as code?',
        'options': ['Jenkins', 'Terraform', 'Selenium', 'Postman'],
        'correctAnswer': 1,
        'explanation':
            'Terraform by HashiCorp is a popular Infrastructure as Code (IaC) tool.',
      },
      {
        'question': 'What is the purpose of a load balancer?',
        'options': [
          'Store data',
          'Distribute traffic across servers',
          'Encrypt data',
          'Monitor logs'
        ],
        'correctAnswer': 1,
        'explanation':
            'A load balancer distributes incoming traffic across multiple servers to ensure availability.',
      },
      {
        'question': 'Which of these is a popular CI/CD tool?',
        'options': ['Photoshop', 'Jenkins', 'Excel', 'Notepad'],
        'correctAnswer': 1,
        'explanation':
            'Jenkins is one of the most widely used open-source CI/CD automation tools.',
      },
      {
        'question': 'What does IaC stand for?',
        'options': [
          'Internet as Code',
          'Infrastructure as Code',
          'Integration as Code',
          'Instance as Cloud'
        ],
        'correctAnswer': 1,
        'explanation':
            'IaC (Infrastructure as Code) is the practice of managing infrastructure through code.',
      },
      {
        'question': 'What is Ansible used for?',
        'options': [
          'Database management',
          'Configuration management',
          'Video editing',
          'Web browsing'
        ],
        'correctAnswer': 1,
        'explanation':
            'Ansible is an open-source automation tool for configuration management and deployment.',
      },
      {
        'question': 'What is the purpose of a VCS in DevOps?',
        'options': [
          'Video Conferencing',
          'Version Control System',
          'Virtual Cloud Server',
          'Variable Control Switch'
        ],
        'correctAnswer': 1,
        'explanation':
            'VCS (Version Control System) tracks changes to code over time, like Git.',
      },
      {
        'question': 'Which cloud platform is owned by Amazon?',
        'options': ['Azure', 'GCP', 'AWS', 'Alibaba Cloud'],
        'correctAnswer': 2,
        'explanation': 'AWS (Amazon Web Services) is owned by Amazon.',
      },
      {
        'question': 'What is GitOps?',
        'options': [
          'A Git hosting service',
          'An operational framework using Git as source of truth',
          'A Git GUI tool',
          'A backup solution'
        ],
        'correctAnswer': 1,
        'explanation':
            'GitOps uses Git repositories as the source of truth for infrastructure and application delivery.',
      },
      {
        'question': 'What does YAML stand for?',
        'options': [
          'Yet Another Markup Language',
          'YAML Ain\'t Markup Language',
          'Your Application Markup Language',
          'Yellow Application Meta Language'
        ],
        'correctAnswer': 1,
        'explanation':
            'YAML stands for "YAML Ain\'t Markup Language" - a human-readable data serialization format.',
      },
      {
        'question': 'What is Prometheus used for?',
        'options': [
          'Code compilation',
          'Monitoring and alerting',
          'Database management',
          'Load balancing'
        ],
        'correctAnswer': 1,
        'explanation':
            'Prometheus is an open-source monitoring and alerting toolkit.',
      },
      {
        'question': 'What is Grafana primarily used for?',
        'options': [
          'Code review',
          'Data visualization and dashboards',
          'Container orchestration',
          'CI/CD pipelines'
        ],
        'correctAnswer': 1,
        'explanation':
            'Grafana is used for data visualization and creating monitoring dashboards.',
      },
      {
        'question': 'What is a blue-green deployment?',
        'options': [
          'Color-coded servers',
          'Two identical production environments for zero-downtime releases',
          'A testing methodology',
          'A security protocol'
        ],
        'correctAnswer': 1,
        'explanation':
            'Blue-green deployment maintains two identical environments to enable zero-downtime releases.',
      },
      {
        'question': 'What is the purpose of a reverse proxy?',
        'options': [
          'To speed up downloads',
          'To act as intermediary for client requests',
          'To store backups',
          'To compile code'
        ],
        'correctAnswer': 1,
        'explanation':
            'A reverse proxy sits between clients and servers, forwarding requests and providing additional features.',
      },
    ],

    'Networking': [
      {
        'question': 'What does IP stand for?',
        'options': [
          'Internet Provider',
          'Internet Protocol',
          'Internal Process',
          'Interface Port'
        ],
        'correctAnswer': 1,
        'explanation':
            'IP stands for Internet Protocol, the principal communications protocol for relaying data across networks.',
      },
      {
        'question': 'Which port does HTTPS typically use?',
        'options': ['80', '443', '22', '21'],
        'correctAnswer': 1,
        'explanation':
            'HTTPS uses port 443 by default for secure web communications.',
      },
      {
        'question': 'What does DNS stand for?',
        'options': [
          'Domain Name System',
          'Digital Network Service',
          'Data Node Server',
          'Dynamic Name Server'
        ],
        'correctAnswer': 0,
        'explanation':
            'DNS (Domain Name System) translates domain names to IP addresses.',
      },
      {
        'question': 'Which layer of the OSI model handles routing?',
        'options': ['Data Link', 'Network', 'Transport', 'Application'],
        'correctAnswer': 1,
        'explanation':
            'The Network layer (Layer 3) handles routing and forwarding of data packets.',
      },
      {
        'question': 'What is a subnet mask used for?',
        'options': [
          'Encrypting data',
          'Dividing IP networks',
          'Compressing files',
          'Storing passwords'
        ],
        'correctAnswer': 1,
        'explanation':
            'A subnet mask is used to divide an IP address into network and host portions.',
      },
      {
        'question': 'Which protocol is used for secure file transfer?',
        'options': ['FTP', 'SFTP', 'HTTP', 'SMTP'],
        'correctAnswer': 1,
        'explanation':
            'SFTP (SSH File Transfer Protocol) provides secure file transfer capabilities.',
      },
      {
        'question': 'What is the default port for SSH?',
        'options': ['21', '22', '23', '25'],
        'correctAnswer': 1,
        'explanation': 'SSH (Secure Shell) uses port 22 by default.',
      },
      {
        'question': 'How many layers are in the OSI model?',
        'options': ['5', '6', '7', '8'],
        'correctAnswer': 2,
        'explanation':
            'The OSI model has 7 layers: Physical, Data Link, Network, Transport, Session, Presentation, Application.',
      },
      {
        'question': 'What does MAC address stand for?',
        'options': [
          'Media Access Control',
          'Machine Access Code',
          'Memory Address Control',
          'Main Application Control'
        ],
        'correctAnswer': 0,
        'explanation':
            'MAC stands for Media Access Control, a unique identifier for network interfaces.',
      },
      {
        'question': 'Which protocol is used for email sending?',
        'options': ['POP3', 'IMAP', 'SMTP', 'HTTP'],
        'correctAnswer': 2,
        'explanation':
            'SMTP (Simple Mail Transfer Protocol) is used for sending emails.',
      },
      {
        'question': 'What is a firewall used for?',
        'options': [
          'Cooling servers',
          'Network security and traffic filtering',
          'Storing data',
          'Speeding up internet'
        ],
        'correctAnswer': 1,
        'explanation':
            'A firewall monitors and controls incoming and outgoing network traffic based on security rules.',
      },
      {
        'question': 'What does VPN stand for?',
        'options': [
          'Virtual Private Network',
          'Very Private Network',
          'Virtual Public Network',
          'Verified Private Node'
        ],
        'correctAnswer': 0,
        'explanation':
            'VPN stands for Virtual Private Network, providing secure connections over the internet.',
      },
      {
        'question': 'Which IP address class is used for large networks?',
        'options': ['Class A', 'Class B', 'Class C', 'Class D'],
        'correctAnswer': 0,
        'explanation':
            'Class A addresses (1.0.0.0 to 126.255.255.255) support the largest number of hosts.',
      },
      {
        'question': 'What is the purpose of ARP?',
        'options': [
          'Address Resolution Protocol - maps IP to MAC',
          'Application Routing Protocol',
          'Advanced Relay Protocol',
          'Automatic Routing Program'
        ],
        'correctAnswer': 0,
        'explanation':
            'ARP (Address Resolution Protocol) maps IP addresses to MAC addresses on a local network.',
      },
    ],

    'Programming': [
      {
        'question': 'What does OOP stand for?',
        'options': [
          'Object-Oriented Programming',
          'Open-Oriented Processing',
          'Operational Output Program',
          'Optional Object Protocol'
        ],
        'correctAnswer': 0,
        'explanation':
            'OOP stands for Object-Oriented Programming, a paradigm based on objects and classes.',
      },
      {
        'question': 'Which of these is NOT a programming language?',
        'options': ['Python', 'HTML', 'JavaScript', 'Java'],
        'correctAnswer': 1,
        'explanation': 'HTML is a markup language, not a programming language.',
      },
      {
        'question': 'What is a variable?',
        'options': [
          'A fixed value',
          'A container for storing data',
          'A type of loop',
          'A function call'
        ],
        'correctAnswer': 1,
        'explanation':
            'A variable is a named container that stores data values in memory.',
      },
      {
        'question': 'What is recursion?',
        'options': [
          'A loop type',
          'A function calling itself',
          'A data type',
          'An error handling method'
        ],
        'correctAnswer': 1,
        'explanation':
            'Recursion occurs when a function calls itself to solve a problem.',
      },
      {
        'question':
            'Which symbol is commonly used for single-line comments in JavaScript?',
        'options': ['#', '//', '/*', '--'],
        'correctAnswer': 1,
        'explanation':
            '// is used for single-line comments in JavaScript, Java, C++, and many other languages.',
      },
      {
        'question': 'What is an array?',
        'options': [
          'A single value',
          'A collection of elements',
          'A function',
          'A loop structure'
        ],
        'correctAnswer': 1,
        'explanation':
            'An array is a data structure that stores a collection of elements.',
      },
      {
        'question': 'What does API stand for?',
        'options': [
          'Application Programming Interface',
          'Advanced Program Integration',
          'Automated Processing Index',
          'Application Process Integration'
        ],
        'correctAnswer': 0,
        'explanation': 'API stands for Application Programming Interface.',
      },
      {
        'question': 'What is a boolean data type?',
        'options': [
          'Numbers only',
          'True or false values',
          'Text strings',
          'Decimal numbers'
        ],
        'correctAnswer': 1,
        'explanation':
            'Boolean is a data type with only two possible values: true or false.',
      },
      {
        'question': 'What is a function in programming?',
        'options': [
          'A type of variable',
          'A reusable block of code',
          'A data structure',
          'A file type'
        ],
        'correctAnswer': 1,
        'explanation':
            'A function is a reusable block of code that performs a specific task.',
      },
      {
        'question': 'What is the difference between == and === in JavaScript?',
        'options': [
          'No difference',
          '=== checks type and value, == only value',
          '== checks type and value, === only value',
          '=== is for strings only'
        ],
        'correctAnswer': 1,
        'explanation':
            '=== (strict equality) checks both type and value, while == only checks value with type coercion.',
      },
      {
        'question': 'What is Git used for?',
        'options': [
          'Web hosting',
          'Version control',
          'Database management',
          'Image editing'
        ],
        'correctAnswer': 1,
        'explanation':
            'Git is a distributed version control system for tracking changes in source code.',
      },
      {
        'question': 'What is a class in OOP?',
        'options': [
          'A type of function',
          'A blueprint for creating objects',
          'A variable type',
          'A loop structure'
        ],
        'correctAnswer': 1,
        'explanation':
            'A class is a blueprint or template for creating objects with properties and methods.',
      },
      {
        'question': 'What is inheritance in OOP?',
        'options': [
          'Copying code',
          'A class acquiring properties from another class',
          'Deleting objects',
          'Creating variables'
        ],
        'correctAnswer': 1,
        'explanation':
            'Inheritance allows a class to inherit properties and methods from a parent class.',
      },
      {
        'question': 'What is JSON?',
        'options': [
          'A programming language',
          'JavaScript Object Notation - a data format',
          'A database',
          'An operating system'
        ],
        'correctAnswer': 1,
        'explanation':
            'JSON (JavaScript Object Notation) is a lightweight data interchange format.',
      },
    ],

    'Cloud': [
      {
        'question': 'Which of these is a major cloud provider?',
        'options': ['Adobe', 'AWS', 'Spotify', 'Slack'],
        'correctAnswer': 1,
        'explanation':
            'AWS (Amazon Web Services) is one of the largest cloud computing platforms.',
      },
      {
        'question': 'What does SaaS stand for?',
        'options': [
          'Software as a Service',
          'System as a Server',
          'Storage as a Solution',
          'Security as a Standard'
        ],
        'correctAnswer': 0,
        'explanation':
            'SaaS (Software as a Service) delivers software over the internet on a subscription basis.',
      },
      {
        'question': 'What is auto-scaling in cloud computing?',
        'options': [
          'Manual server management',
          'Automatic resource adjustment based on demand',
          'Fixed resource allocation',
          'Data backup service'
        ],
        'correctAnswer': 1,
        'explanation':
            'Auto-scaling automatically adjusts computing resources based on current demand.',
      },
      {
        'question': 'What does IaaS stand for?',
        'options': [
          'Internet as a Solution',
          'Infrastructure as a Service',
          'Instance as a Server',
          'Integration as a Standard'
        ],
        'correctAnswer': 1,
        'explanation':
            'IaaS (Infrastructure as a Service) provides virtualized computing resources over the internet.',
      },
      {
        'question': 'Which service model gives the most control to users?',
        'options': ['SaaS', 'PaaS', 'IaaS', 'FaaS'],
        'correctAnswer': 2,
        'explanation':
            'IaaS provides the most control, allowing users to manage the entire infrastructure stack.',
      },
      {
        'question': 'What is PaaS?',
        'options': [
          'Platform as a Service',
          'Program as a Solution',
          'Private as a Server',
          'Process as a Standard'
        ],
        'correctAnswer': 0,
        'explanation':
            'PaaS (Platform as a Service) provides a platform for developing and deploying applications.',
      },
      {
        'question': 'What is serverless computing?',
        'options': [
          'Computing without any servers',
          'Cloud provider manages server infrastructure',
          'Using only local computers',
          'Offline computing'
        ],
        'correctAnswer': 1,
        'explanation':
            'Serverless means the cloud provider handles server management; developers focus on code.',
      },
      {
        'question': 'What is AWS Lambda?',
        'options': [
          'A database service',
          'A serverless compute service',
          'A storage service',
          'A networking service'
        ],
        'correctAnswer': 1,
        'explanation':
            'AWS Lambda is a serverless compute service that runs code in response to events.',
      },
      {
        'question': 'What is cloud storage?',
        'options': [
          'Local hard drive',
          'Remote data storage accessed via internet',
          'USB drive',
          'CD-ROM'
        ],
        'correctAnswer': 1,
        'explanation':
            'Cloud storage is data storage on remote servers accessed via the internet.',
      },
      {
        'question': 'What is a CDN?',
        'options': [
          'Central Data Network',
          'Content Delivery Network',
          'Cloud Domain Name',
          'Computer Distribution Node'
        ],
        'correctAnswer': 1,
        'explanation':
            'CDN (Content Delivery Network) distributes content from servers closer to users for faster access.',
      },
      {
        'question': 'What is multi-cloud?',
        'options': [
          'Using multiple storage devices',
          'Using services from multiple cloud providers',
          'Multiple users on one cloud',
          'Cloud backup system'
        ],
        'correctAnswer': 1,
        'explanation':
            'Multi-cloud is using cloud services from more than one cloud provider.',
      },
      {
        'question': 'What is a virtual machine?',
        'options': [
          'A physical server',
          'Software emulation of a computer',
          'A type of database',
          'A networking device'
        ],
        'correctAnswer': 1,
        'explanation':
            'A virtual machine is a software-based emulation of a physical computer.',
      },
      {
        'question': 'What is cloud elasticity?',
        'options': [
          'Cloud flexibility',
          'Ability to scale resources up or down as needed',
          'Cloud security feature',
          'Data compression'
        ],
        'correctAnswer': 1,
        'explanation':
            'Elasticity is the ability to dynamically provision and de-provision resources as needed.',
      },
      {
        'question': 'What is Azure?',
        'options': [
          'Amazon\'s cloud platform',
          'Microsoft\'s cloud platform',
          'Google\'s cloud platform',
          'IBM\'s cloud platform'
        ],
        'correctAnswer': 1,
        'explanation':
            'Microsoft Azure is Microsoft\'s cloud computing platform.',
      },
    ],

    'Docker': [
      {
        'question': 'What is Docker primarily used for?',
        'options': [
          'Database management',
          'Containerization',
          'Video editing',
          'Email services'
        ],
        'correctAnswer': 1,
        'explanation':
            'Docker is a platform for developing, shipping, and running applications in containers.',
      },
      {
        'question': 'What is a Docker image?',
        'options': [
          'A running container',
          'A template for creating containers',
          'A network configuration',
          'A log file'
        ],
        'correctAnswer': 1,
        'explanation':
            'A Docker image is a read-only template used to create containers.',
      },
      {
        'question': 'Which file is used to define a Docker image?',
        'options': ['docker.yml', 'Dockerfile', 'container.json', 'image.xml'],
        'correctAnswer': 1,
        'explanation':
            'A Dockerfile contains instructions for building a Docker image.',
      },
      {
        'question': 'What command runs a Docker container?',
        'options': [
          'docker start',
          'docker run',
          'docker execute',
          'docker launch'
        ],
        'correctAnswer': 1,
        'explanation':
            '\'docker run\' creates and starts a new container from an image.',
      },
      {
        'question': 'What is Docker Hub?',
        'options': [
          'A code editor',
          'A container registry',
          'A monitoring tool',
          'A database service'
        ],
        'correctAnswer': 1,
        'explanation':
            'Docker Hub is a cloud-based registry for storing and sharing Docker images.',
      },
      {
        'question': 'What is a Docker container?',
        'options': [
          'A virtual machine',
          'A running instance of an image',
          'A configuration file',
          'A network protocol'
        ],
        'correctAnswer': 1,
        'explanation': 'A container is a running instance of a Docker image.',
      },
      {
        'question': 'What command lists running containers?',
        'options': ['docker list', 'docker ps', 'docker show', 'docker view'],
        'correctAnswer': 1,
        'explanation': '\'docker ps\' lists all currently running containers.',
      },
      {
        'question': 'What is Docker Compose used for?',
        'options': [
          'Building images',
          'Defining multi-container applications',
          'Monitoring containers',
          'Backing up data'
        ],
        'correctAnswer': 1,
        'explanation':
            'Docker Compose is used to define and run multi-container Docker applications.',
      },
      {
        'question': 'What command stops a running container?',
        'options': ['docker end', 'docker stop', 'docker kill', 'docker halt'],
        'correctAnswer': 1,
        'explanation': '\'docker stop\' gracefully stops a running container.',
      },
      {
        'question': 'What is a Docker volume?',
        'options': [
          'Container memory',
          'Persistent storage for containers',
          'Network bandwidth',
          'CPU allocation'
        ],
        'correctAnswer': 1,
        'explanation':
            'Docker volumes are used for persistent data storage that survives container restarts.',
      },
      {
        'question': 'What command builds a Docker image?',
        'options': [
          'docker create',
          'docker build',
          'docker make',
          'docker compile'
        ],
        'correctAnswer': 1,
        'explanation': '\'docker build\' creates an image from a Dockerfile.',
      },
      {
        'question': 'What is the purpose of .dockerignore file?',
        'options': [
          'To store Docker credentials',
          'To exclude files from Docker build context',
          'To configure Docker settings',
          'To list container ports'
        ],
        'correctAnswer': 1,
        'explanation':
            '.dockerignore specifies files and directories to exclude from the build context.',
      },
      {
        'question': 'What is Docker networking used for?',
        'options': [
          'Container storage',
          'Container communication',
          'Image building',
          'Log management'
        ],
        'correctAnswer': 1,
        'explanation':
            'Docker networking enables containers to communicate with each other and external networks.',
      },
      {
        'question': 'What command removes a Docker image?',
        'options': [
          'docker delete',
          'docker rmi',
          'docker remove',
          'docker erase'
        ],
        'correctAnswer': 1,
        'explanation':
            '\'docker rmi\' (remove image) deletes a Docker image from the local system.',
      },
    ],

    'Kubernetes': [
      {
        'question': 'What is Kubernetes primarily used for?',
        'options': [
          'Database management',
          'Container orchestration',
          'Web development',
          'Email services'
        ],
        'correctAnswer': 1,
        'explanation':
            'Kubernetes is an open-source platform for automating container deployment and management.',
      },
      {
        'question': 'What is a Kubernetes Pod?',
        'options': [
          'A virtual machine',
          'The smallest deployable unit',
          'A network configuration',
          'A storage volume'
        ],
        'correctAnswer': 1,
        'explanation':
            'A Pod is the smallest deployable unit in Kubernetes, containing one or more containers.',
      },
      {
        'question': 'What does "kubectl" stand for?',
        'options': [
          'Kubernetes Controller',
          'Kubernetes Control',
          'Kube Control Tool',
          'Kube Command Tool Line'
        ],
        'correctAnswer': 1,
        'explanation':
            'kubectl is the Kubernetes command-line tool for interacting with clusters.',
      },
      {
        'question': 'What is a Kubernetes Deployment?',
        'options': [
          'A one-time job',
          'A way to manage replicated applications',
          'A storage solution',
          'A network policy'
        ],
        'correctAnswer': 1,
        'explanation':
            'A Deployment manages a set of replicated Pods, ensuring desired state is maintained.',
      },
      {
        'question': 'What is a Kubernetes Service?',
        'options': [
          'A container image',
          'An abstraction for exposing applications',
          'A logging tool',
          'A backup solution'
        ],
        'correctAnswer': 1,
        'explanation':
            'A Service is an abstraction that exposes an application running on Pods as a network service.',
      },
      {
        'question': 'What is a Kubernetes Node?',
        'options': [
          'A container',
          'A worker machine in the cluster',
          'A configuration file',
          'A network protocol'
        ],
        'correctAnswer': 1,
        'explanation':
            'A Node is a worker machine (physical or virtual) that runs containerized applications.',
      },
      {
        'question': 'What is a Kubernetes Namespace?',
        'options': [
          'A container name',
          'A way to divide cluster resources',
          'A storage type',
          'A networking mode'
        ],
        'correctAnswer': 1,
        'explanation':
            'Namespaces divide cluster resources between multiple users or projects.',
      },
      {
        'question': 'What is a Kubernetes ReplicaSet?',
        'options': [
          'A backup system',
          'Ensures specified number of pod replicas are running',
          'A storage solution',
          'A network configuration'
        ],
        'correctAnswer': 1,
        'explanation':
            'A ReplicaSet ensures that a specified number of pod replicas are running at any time.',
      },
      {
        'question': 'What is a ConfigMap in Kubernetes?',
        'options': [
          'A network map',
          'Stores configuration data as key-value pairs',
          'A cluster diagram',
          'A deployment strategy'
        ],
        'correctAnswer': 1,
        'explanation':
            'ConfigMap stores configuration data that can be consumed by pods.',
      },
      {
        'question': 'What is a Kubernetes Secret?',
        'options': [
          'A hidden pod',
          'Stores sensitive information like passwords',
          'A private network',
          'An encrypted volume'
        ],
        'correctAnswer': 1,
        'explanation':
            'Secrets store sensitive information such as passwords, tokens, or keys.',
      },
      {
        'question': 'What is the Kubernetes control plane?',
        'options': [
          'A worker node',
          'Components that manage the cluster',
          'A container runtime',
          'A storage system'
        ],
        'correctAnswer': 1,
        'explanation':
            'The control plane manages the overall state of the cluster.',
      },
      {
        'question': 'What is an Ingress in Kubernetes?',
        'options': [
          'Internal pod communication',
          'Manages external access to services',
          'A type of storage',
          'A logging feature'
        ],
        'correctAnswer': 1,
        'explanation':
            'Ingress manages external access to services, typically HTTP/HTTPS.',
      },
      {
        'question': 'What is Helm in the Kubernetes ecosystem?',
        'options': [
          'A monitoring tool',
          'A package manager for Kubernetes',
          'A networking plugin',
          'A storage driver'
        ],
        'correctAnswer': 1,
        'explanation':
            'Helm is a package manager that helps deploy and manage Kubernetes applications.',
      },
      {
        'question': 'What is a StatefulSet?',
        'options': [
          'A stateless application manager',
          'Manages stateful applications with persistent identity',
          'A network policy',
          'A logging system'
        ],
        'correctAnswer': 1,
        'explanation':
            'StatefulSet manages stateful applications requiring persistent storage and stable identities.',
      },
    ],

    // ===== GENERAL CATEGORIES =====
    'Sports': [
      {
        'question': 'Which country won the 2018 FIFA World Cup?',
        'options': ['Brazil', 'Germany', 'France', 'Argentina'],
        'correctAnswer': 2,
        'explanation':
            'France won the 2018 FIFA World Cup, defeating Croatia in the final.',
      },
      {
        'question': 'How many players are there in a basketball team?',
        'options': ['5', '6', '7', '11'],
        'correctAnswer': 0,
        'explanation': 'A standard basketball team has 5 players on the court.',
      },
      {
        'question': 'Which sport uses a shuttlecock?',
        'options': ['Tennis', 'Badminton', 'Squash', 'Table Tennis'],
        'correctAnswer': 1,
        'explanation': 'Badminton is played with a shuttlecock.',
      },
      {
        'question': 'What is the diameter of a basketball hoop in inches?',
        'options': ['16 inches', '18 inches', '20 inches', '22 inches'],
        'correctAnswer': 1,
        'explanation': 'A basketball hoop has a diameter of 18 inches (46 cm).',
      },
      {
        'question': 'How many Grand Slam tennis tournaments are there?',
        'options': ['3', '4', '5', '6'],
        'correctAnswer': 1,
        'explanation':
            'There are 4 Grand Slams: Australian Open, French Open, Wimbledon, and US Open.',
      },
      {
        'question': 'Which country hosted the 2020 Summer Olympics?',
        'options': ['China', 'Brazil', 'Japan', 'UK'],
        'correctAnswer': 2,
        'explanation':
            'Japan hosted the 2020 Summer Olympics (held in 2021 due to COVID-19).',
      },
      {
        'question': 'How many players are on a soccer team on the field?',
        'options': ['9', '10', '11', '12'],
        'correctAnswer': 2,
        'explanation':
            'A soccer team has 11 players on the field, including the goalkeeper.',
      },
      {
        'question': 'What sport is known as "the gentleman\'s game"?',
        'options': ['Golf', 'Cricket', 'Tennis', 'Polo'],
        'correctAnswer': 1,
        'explanation':
            'Cricket is traditionally known as "the gentleman\'s game".',
      },
      {
        'question': 'How long is an Olympic swimming pool?',
        'options': ['25 meters', '50 meters', '100 meters', '75 meters'],
        'correctAnswer': 1,
        'explanation': 'An Olympic swimming pool is 50 meters long.',
      },
      {
        'question': 'Which sport uses the term "home run"?',
        'options': ['Cricket', 'Baseball', 'Golf', 'Hockey'],
        'correctAnswer': 1,
        'explanation':
            'A home run is a hit in baseball that allows the batter to score.',
      },
      {
        'question': 'What is the maximum score in a single frame of bowling?',
        'options': ['10', '20', '30', '50'],
        'correctAnswer': 2,
        'explanation':
            'A strike in the 10th frame can yield a maximum of 30 points.',
      },
      {
        'question': 'In which sport would you perform a slam dunk?',
        'options': ['Volleyball', 'Basketball', 'Tennis', 'Badminton'],
        'correctAnswer': 1,
        'explanation':
            'A slam dunk is a basketball move where a player dunks the ball through the hoop.',
      },
      {
        'question': 'How many holes are there in a standard golf course?',
        'options': ['9', '12', '18', '21'],
        'correctAnswer': 2,
        'explanation': 'A standard golf course has 18 holes.',
      },
      {
        'question': 'Which country invented the sport of rugby?',
        'options': ['Australia', 'England', 'New Zealand', 'South Africa'],
        'correctAnswer': 1,
        'explanation': 'Rugby was invented in England at Rugby School in 1823.',
      },
    ],

    'Science': [
      {
        'question': 'What is the chemical symbol for Gold?',
        'options': ['Ag', 'Fe', 'Au', 'Cu'],
        'correctAnswer': 2,
        'explanation': 'Au comes from the Latin word for gold, Aurum.',
      },
      {
        'question': 'Which planet is closest to the Sun?',
        'options': ['Venus', 'Mars', 'Mercury', 'Earth'],
        'correctAnswer': 2,
        'explanation': 'Mercury is the closest planet to the Sun.',
      },
      {
        'question': 'What is the hardest natural substance on Earth?',
        'options': ['Gold', 'Iron', 'Diamond', 'Platinum'],
        'correctAnswer': 2,
        'explanation': 'Diamond is the hardest known natural material.',
      },
      {
        'question': 'What is the main component of natural gas?',
        'options': ['Butane', 'Ethane', 'Methane', 'Propane'],
        'correctAnswer': 2,
        'explanation': 'Methane makes up about 70-90% of natural gas.',
      },
      {
        'question': 'What is the speed of light in vacuum?',
        'options': [
          '299,792 km/s',
          '150,000 km/s',
          '1,000,000 km/s',
          '500,000 km/s'
        ],
        'correctAnswer': 0,
        'explanation':
            'Light travels at approximately 299,792 kilometers per second in a vacuum.',
      },
      {
        'question': 'How many bones are in the adult human body?',
        'options': ['186', '206', '226', '256'],
        'correctAnswer': 1,
        'explanation': 'An adult human body has 206 bones.',
      },
      {
        'question': 'What is the chemical formula for water?',
        'options': ['H2O', 'CO2', 'NaCl', 'O2'],
        'correctAnswer': 0,
        'explanation':
            'Water is composed of two hydrogen atoms and one oxygen atom (H2O).',
      },
      {
        'question': 'Which organ pumps blood throughout the body?',
        'options': ['Lungs', 'Liver', 'Heart', 'Kidney'],
        'correctAnswer': 2,
        'explanation':
            'The heart pumps blood throughout the circulatory system.',
      },
      {
        'question': 'What is the largest planet in our solar system?',
        'options': ['Saturn', 'Jupiter', 'Neptune', 'Uranus'],
        'correctAnswer': 1,
        'explanation': 'Jupiter is the largest planet in our solar system.',
      },
      {
        'question': 'What gas do plants absorb from the atmosphere?',
        'options': ['Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen'],
        'correctAnswer': 2,
        'explanation': 'Plants absorb carbon dioxide for photosynthesis.',
      },
      {
        'question': 'What is the center of an atom called?',
        'options': ['Electron', 'Proton', 'Nucleus', 'Neutron'],
        'correctAnswer': 2,
        'explanation':
            'The nucleus is the center of an atom, containing protons and neutrons.',
      },
      {
        'question': 'Which blood type is known as the universal donor?',
        'options': ['A', 'B', 'AB', 'O'],
        'correctAnswer': 3,
        'explanation': 'Type O negative is the universal donor blood type.',
      },
      {
        'question': 'What is the unit of electrical resistance?',
        'options': ['Volt', 'Ampere', 'Ohm', 'Watt'],
        'correctAnswer': 2,
        'explanation': 'Ohm is the unit of electrical resistance.',
      },
      {
        'question': 'What is the boiling point of water at sea level?',
        'options': ['90°C', '100°C', '110°C', '120°C'],
        'correctAnswer': 1,
        'explanation': 'Water boils at 100°C (212°F) at sea level.',
      },
    ],

    'History': [
      {
        'question': 'Who was the first President of the United States?',
        'options': [
          'Thomas Jefferson',
          'Abraham Lincoln',
          'George Washington',
          'John Adams'
        ],
        'correctAnswer': 2,
        'explanation':
            'George Washington served as the first U.S. President from 1789 to 1797.',
      },
      {
        'question': 'In which year did World War II end?',
        'options': ['1943', '1944', '1945', '1946'],
        'correctAnswer': 2,
        'explanation': 'World War II ended in 1945.',
      },
      {
        'question': 'Who discovered America?',
        'options': [
          'Vasco da Gama',
          'Christopher Columbus',
          'James Cook',
          'Marco Polo'
        ],
        'correctAnswer': 1,
        'explanation':
            'Christopher Columbus is credited with discovering the Americas in 1492.',
      },
      {
        'question': 'The Great Wall of China was built during which dynasty?',
        'options': [
          'Han Dynasty',
          'Ming Dynasty',
          'Qin Dynasty',
          'Tang Dynasty'
        ],
        'correctAnswer': 2,
        'explanation':
            'The Great Wall was primarily built during the Qin Dynasty under Emperor Qin Shi Huang.',
      },
      {
        'question': 'Who was the first person to walk on the moon?',
        'options': [
          'Buzz Aldrin',
          'Neil Armstrong',
          'Yuri Gagarin',
          'John Glenn'
        ],
        'correctAnswer': 1,
        'explanation':
            'Neil Armstrong became the first person to walk on the moon on July 20, 1969.',
      },
      {
        'question': 'In which year did the Titanic sink?',
        'options': ['1910', '1912', '1914', '1916'],
        'correctAnswer': 1,
        'explanation': 'The Titanic sank on April 15, 1912.',
      },
      {
        'question': 'Who painted the Sistine Chapel ceiling?',
        'options': [
          'Leonardo da Vinci',
          'Raphael',
          'Michelangelo',
          'Donatello'
        ],
        'correctAnswer': 2,
        'explanation':
            'Michelangelo painted the Sistine Chapel ceiling between 1508 and 1512.',
      },
      {
        'question': 'Which empire was ruled by Julius Caesar?',
        'options': [
          'Greek Empire',
          'Roman Empire',
          'Persian Empire',
          'Ottoman Empire'
        ],
        'correctAnswer': 1,
        'explanation': 'Julius Caesar was a Roman general and statesman.',
      },
      {
        'question': 'The French Revolution began in which year?',
        'options': ['1776', '1789', '1799', '1804'],
        'correctAnswer': 1,
        'explanation': 'The French Revolution began in 1789.',
      },
      {
        'question': 'Who wrote the Declaration of Independence?',
        'options': [
          'George Washington',
          'Benjamin Franklin',
          'Thomas Jefferson',
          'John Adams'
        ],
        'correctAnswer': 2,
        'explanation':
            'Thomas Jefferson was the primary author of the Declaration of Independence.',
      },
      {
        'question': 'What ancient wonder was located in Egypt?',
        'options': [
          'Hanging Gardens',
          'Colossus of Rhodes',
          'Great Pyramid of Giza',
          'Lighthouse of Alexandria'
        ],
        'correctAnswer': 2,
        'explanation':
            'The Great Pyramid of Giza is the oldest of the Seven Wonders and located in Egypt.',
      },
      {
        'question':
            'Which war was fought between the North and South in America?',
        'options': [
          'Revolutionary War',
          'Civil War',
          'War of 1812',
          'Mexican-American War'
        ],
        'correctAnswer': 1,
        'explanation':
            'The American Civil War (1861-1865) was fought between Northern and Southern states.',
      },
      {
        'question': 'Who was the leader of Nazi Germany?',
        'options': ['Mussolini', 'Stalin', 'Hitler', 'Churchill'],
        'correctAnswer': 2,
        'explanation':
            'Adolf Hitler was the leader of Nazi Germany from 1933 to 1945.',
      },
      {
        'question': 'The Renaissance began in which country?',
        'options': ['France', 'Germany', 'Italy', 'Spain'],
        'correctAnswer': 2,
        'explanation': 'The Renaissance began in Italy in the 14th century.',
      },
    ],

    'Technology': [
      {
        'question': 'Who is the co-founder of Microsoft?',
        'options': ['Steve Jobs', 'Bill Gates', 'Mark Zuckerberg', 'Elon Musk'],
        'correctAnswer': 1,
        'explanation': 'Bill Gates co-founded Microsoft with Paul Allen.',
      },
      {
        'question': 'What does CPU stand for?',
        'options': [
          'Central Process Unit',
          'Central Processing Unit',
          'Computer Personal Unit',
          'Central Processor Unit'
        ],
        'correctAnswer': 1,
        'explanation': 'CPU stands for Central Processing Unit.',
      },
      {
        'question': 'Which company created the iPhone?',
        'options': ['Samsung', 'Google', 'Apple', 'Nokia'],
        'correctAnswer': 2,
        'explanation': 'Apple Inc. created the iPhone.',
      },
      {
        'question': 'What year was the first commercial computer produced?',
        'options': ['1945', '1951', '1960', '1972'],
        'correctAnswer': 1,
        'explanation':
            'The UNIVAC I was the first commercial computer, produced in 1951.',
      },
      {
        'question': 'What does RAM stand for?',
        'options': [
          'Random Access Memory',
          'Read Access Memory',
          'Rapid Access Module',
          'Random Automated Memory'
        ],
        'correctAnswer': 0,
        'explanation':
            'RAM stands for Random Access Memory, a type of volatile computer memory.',
      },
      {
        'question': 'Who invented the World Wide Web?',
        'options': ['Bill Gates', 'Steve Jobs', 'Tim Berners-Lee', 'Vint Cerf'],
        'correctAnswer': 2,
        'explanation': 'Tim Berners-Lee invented the World Wide Web in 1989.',
      },
      {
        'question': 'What does GPU stand for?',
        'options': [
          'General Processing Unit',
          'Graphics Processing Unit',
          'Global Process Unit',
          'Graphics Pixel Unit'
        ],
        'correctAnswer': 1,
        'explanation': 'GPU stands for Graphics Processing Unit.',
      },
      {
        'question': 'Which company developed Android?',
        'options': ['Apple', 'Microsoft', 'Google', 'Samsung'],
        'correctAnswer': 2,
        'explanation':
            'Android was developed by Google (originally Android Inc., acquired by Google).',
      },
      {
        'question': 'What is the name of Apple\'s virtual assistant?',
        'options': ['Alexa', 'Cortana', 'Siri', 'Google Assistant'],
        'correctAnswer': 2,
        'explanation': 'Siri is Apple\'s virtual assistant.',
      },
      {
        'question': 'What does SSD stand for?',
        'options': [
          'Solid State Drive',
          'Super Speed Disk',
          'System Storage Device',
          'Serial Storage Drive'
        ],
        'correctAnswer': 0,
        'explanation':
            'SSD stands for Solid State Drive, a faster storage device with no moving parts.',
      },
      {
        'question': 'Who founded Facebook?',
        'options': ['Elon Musk', 'Mark Zuckerberg', 'Jeff Bezos', 'Larry Page'],
        'correctAnswer': 1,
        'explanation': 'Mark Zuckerberg founded Facebook in 2004.',
      },
      {
        'question': 'What does USB stand for?',
        'options': [
          'Universal Serial Bus',
          'Ultra Speed Bus',
          'United System Bridge',
          'Universal System Byte'
        ],
        'correctAnswer': 0,
        'explanation': 'USB stands for Universal Serial Bus.',
      },
      {
        'question': 'What year was the first iPhone released?',
        'options': ['2005', '2006', '2007', '2008'],
        'correctAnswer': 2,
        'explanation': 'The first iPhone was released on June 29, 2007.',
      },
      {
        'question': 'Which company makes the PlayStation?',
        'options': ['Microsoft', 'Nintendo', 'Sony', 'Sega'],
        'correctAnswer': 2,
        'explanation': 'Sony manufactures the PlayStation gaming console.',
      },
    ],

    'General Knowledge': [
      {
        'question': 'What is the capital of France?',
        'options': ['London', 'Paris', 'Berlin', 'Madrid'],
        'correctAnswer': 1,
        'explanation': 'Paris is the capital and most populous city of France.',
      },
      {
        'question': 'Which planet is known as the Red Planet?',
        'options': ['Venus', 'Jupiter', 'Mars', 'Saturn'],
        'correctAnswer': 2,
        'explanation': 'Mars appears red due to iron oxide on its surface.',
      },
      {
        'question': 'Who painted the Mona Lisa?',
        'options': [
          'Vincent van Gogh',
          'Leonardo da Vinci',
          'Pablo Picasso',
          'Michelangelo'
        ],
        'correctAnswer': 1,
        'explanation':
            'Leonardo da Vinci painted the Mona Lisa in the early 16th century.',
      },
      {
        'question': 'What does the acronym "API" stand for?',
        'options': [
          'Automated Program Interface',
          'Application Programming Interface',
          'Advanced Processing Index',
          'Applied Protocol Integration'
        ],
        'correctAnswer': 1,
        'explanation':
            'API stands for Application Programming Interface, a set of rules for building software.',
      },
      {
        'question': 'In web development, what does CSS stand for?',
        'options': [
          'Creative Style Sheets',
          'Computer Style Syntax',
          'Cascading Style Sheets',
          'Complex Sprite Sheets'
        ],
        'correctAnswer': 2,
        'explanation':
            'CSS stands for Cascading Style Sheets, used for styling the layout of web pages.',
      },
      {
        'question': 'Which of the following is a NoSQL database?',
        'options': ['MySQL', 'PostgreSQL', 'MongoDB', 'Oracle'],
        'correctAnswer': 2,
        'explanation': 'MongoDB is a popular document-oriented NoSQL database.',
      },
      {
        'question': 'What is the largest ocean on Earth?',
        'options': [
          'Atlantic Ocean',
          'Indian Ocean',
          'Pacific Ocean',
          'Arctic Ocean'
        ],
        'correctAnswer': 2,
        'explanation':
            'The Pacific Ocean is the largest and deepest ocean on Earth.',
      },
      {
        'question': 'How many continents are there on Earth?',
        'options': ['5', '6', '7', '8'],
        'correctAnswer': 2,
        'explanation':
            'There are 7 continents: Africa, Antarctica, Asia, Australia, Europe, North America, and South America.',
      },
      {
        'question': 'What is the tallest mountain in the world?',
        'options': ['K2', 'Mount Everest', 'Kangchenjunga', 'Makalu'],
        'correctAnswer': 1,
        'explanation':
            'Mount Everest is the tallest mountain at 8,849 meters above sea level.',
      },
      {
        'question': 'Which language has the most native speakers?',
        'options': ['English', 'Spanish', 'Mandarin Chinese', 'Hindi'],
        'correctAnswer': 2,
        'explanation':
            'Mandarin Chinese has the most native speakers in the world.',
      },
      {
        'question': 'What is the currency of Japan?',
        'options': ['Yuan', 'Won', 'Yen', 'Ringgit'],
        'correctAnswer': 2,
        'explanation': 'The Yen is the official currency of Japan.',
      },
      {
        'question': 'Which country is known as the Land of the Rising Sun?',
        'options': ['China', 'Korea', 'Japan', 'Thailand'],
        'correctAnswer': 2,
        'explanation': 'Japan is known as the Land of the Rising Sun.',
      },
      {
        'question': 'What is the smallest country in the world?',
        'options': ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'],
        'correctAnswer': 1,
        'explanation':
            'Vatican City is the smallest country in the world by area.',
      },
      {
        'question': 'How many days are in a leap year?',
        'options': ['364', '365', '366', '367'],
        'correctAnswer': 2,
        'explanation':
            'A leap year has 366 days, with February having 29 days.',
      },
    ],
  };

  /// Get questions for a specific category
  /// Falls back to 'General Knowledge' if category not found
  static List<Map<String, dynamic>> getQuestions(String category) {
    return categoriesData[category] ?? categoriesData['General Knowledge']!;
  }

  /// Get the count of questions available for a category
  static int getQuestionCount(String category) {
    return categoriesData[category]?.length ??
        categoriesData['General Knowledge']!.length;
  }

  /// Get all available category names
  static List<String> getAvailableCategories() {
    return categoriesData.keys.toList();
  }

  /// Check if a category exists in the repository
  static bool hasCategory(String category) {
    return categoriesData.containsKey(category);
  }
}
