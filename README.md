# DevOps Demo Project: Java App CI/CD with Jenkins

## Flow
Developer -> GitHub -> (webhook) -> Jenkins Controller -> Linux Agent
-> Build -> Test -> Package -> Deploy to Dev Server (EC2)

## Servers (Ubuntu EC2)
| Server | Install cheyalsinavi | Open ports (Security Group) |
|---|---|---|
| Jenkins Controller | Jenkins, Java | 22, 8080 |
| Agent | Java 17, Maven, Git | 22 (Controller nundi) |
| Dev Server | Java 17, curl | 22 (Agent nundi), 8081 (mee IP) |

Agent / Dev server:

    sudo apt update
    sudo apt install -y openjdk-17-jdk maven git curl   # Dev server ki openjdk-17-jre, curl chalu

Controller lo Java version, mee Jenkins version ki kavalsinadi undali.
Agent lo Java version kuda Controller tho match avvali.

## Steps
1. GitHub lo kotha repo create chesi ee files push cheyandi:

        git init
        git add .
        git update-index --chmod=+x deploy.sh
        git commit -m "first commit"
        git branch -M main
        git remote add origin <mee-repo-url>
        git push -u origin main

2. Jenkins plugins: Pipeline, Git, GitHub, SSH Agent.
3. Manage Jenkins > Nodes: agent add chesi label `linux` ivvandi.
4. Manage Jenkins > Credentials: "SSH Username with private key", ID `dev-server-key`,
   username `ubuntu`, key = Dev server .pem content.
5. `Jenkinsfile` lo DEV_SERVER_IP marchi push cheyandi.
6. New Item > Pipeline > "GitHub hook trigger for GITScm polling" tick >
   Pipeline script from SCM > Git > repo URL, branch `*/main` > Script Path `Jenkinsfile`.
7. GitHub repo > Settings > Webhooks > Payload URL `http://<jenkins-public-ip>:8080/github-webhook/`,
   Content type `application/json`, event: push.
   (GitHub nundi port 8080 reach avvali.)
8. Modati sari "Build Now" kottandi.

## Demo ela chupinchali
1. Browser lo `http://<dev-server-ip>:8081` open cheyandi (Version 1.0).
2. `App.java` lo "Version 1.0" ni "Version 2.0" ga marchi push cheyandi.
3. Jenkins lo build automatic ga start avvadam chupinchandi.
4. Page refresh chesthe Version 2.0 kanipisthundi.
5. Test fail ayithe deploy aagipothundani chupinchadaniki, message lo "DevOps Demo" theesesi push cheyandi.

## Troubleshooting
- `Permission denied (publickey)`: credential username/key check cheyandi.
- `mvn: not found`: agent lo Maven install cheyandi.
- Webhook trigger avvakapothe: GitHub > Webhooks > Recent Deliveries chudandi.
