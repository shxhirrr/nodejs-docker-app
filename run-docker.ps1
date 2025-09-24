docker build -t my-node-app .

$oldContainer = docker ps -aq -f name=my-node-app
if ($oldContainer) {
    docker stop $oldContainer
    docker rm $oldContainer
}

docker run -d -p 3000:3000 --name my-node-app my-node-app
