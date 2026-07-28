##This database server within docker container contains a database named employees, you can list out the data of the table employee within employees database using SELECT * FROM employee; query.
##We want to run this query from outside the container using docker exec command and also want to use Heredocs String

sudo docker ps

sudo docker exec my_postgres_container bash -c "psql -U postgres -d employees << EOF
select * from employee;
EOF"