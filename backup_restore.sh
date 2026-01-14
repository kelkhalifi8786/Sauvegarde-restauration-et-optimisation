#!/bin/bash

mysqldump -u root -p universite > universite_full.sql
mysqldump -u root -p --no-data universite > universite_schema.sql
mysqldump -u root -p --no-create-info universite > universite_data.sql

mysql -u root -p universite_test < universite_full.sql

mysql -u root -p universite -e "ANALYZE TABLE INSCRIPTION;"
mysql -u root -p universite -e "OPTIMIZE TABLE INSCRIPTION;"
