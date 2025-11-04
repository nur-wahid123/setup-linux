docker network create my-app
docker volume create pgdata
docker run -d --name psql --restart unless-stopped -p 5432:5432 -e POSTGRES_PASSWORD=root -v pgdata:/var/lib/postgresql --network my-app docker.io/postgres
docker run -d  --name minio  -p 9000:9000  -p 9001:9001  -e "MINIO_ROOT_USER=indrabro"  -e "MINIO_ROOT_PASSWORD=password"  -v "/var/lib/minio/data:/data" --restart unless-stopped  minio/minio server /data --console-address ":9001"
docker run -d  --name redis --restart unless-stopped --network my-app  -p 6379:6379  redis:latest
