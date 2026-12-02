## Secure Web Application ##
Description: A Flask application secured by a Nginx reverse proxy which is an intermediary between the application backend servers
                and the external client.

# Commands
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

# Includes a HEALTHCHECK for the application (starting -> healthy/unhealthy)
docker ps

docker network inspct app-nginx-network

curl -I http://localhost:8080/health
curl -v http://localhost:8080/health

# Maintenance Mode
make enable-maintenance
make disable-maintenance
# Check when maintenance is enabled/disabled
curl http://localhost:8080/ 

terraform destroy