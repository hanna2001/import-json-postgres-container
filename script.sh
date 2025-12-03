cat ./docker-entrypoint-initdb.d/data.json | jq -c '.[]' | while read -r row;
do
    name=$(echo "$row" | jq -r '.name')
    email=$(echo "$row" | jq -r '.email')
    psql -U "postgres" -d "postgres" -c \
    "INSERT INTO sample (name,email) VALUES ('$name','$email');"
done