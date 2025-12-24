set -ex
#set registry
USERNAME=480566553880.dkr.ecr.ap-northeast-1.amazonaws.com
# image name
IMAGE=cjc102-21-ecr-repo
docker build -t $USERNAME/$IMAGE:latest .
version=`cat VERSION`
echo "version: $version"
docker tag $USERNAME/$IMAGE:latest $USERNAME/$IMAGE:$version
docker push $USERNAME/$IMAGE:$version

