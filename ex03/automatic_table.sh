#!/bin/bash
CONTAINER=piscineds_db
DBUSER=fishaq
DB=piscineds

for file in customer/*.csv; do
    table=$(basename "$file" .csv)
    echo "Creating $table..."

    docker exec -i $CONTAINER psql -U $DBUSER -d $DB -c "
        CREATE TABLE IF NOT EXISTS $table (
            event_time   TIMESTAMP,
            event_type   VARCHAR(50),
            product_id   INTEGER,
            price        NUMERIC(10,2),
            user_id      BIGINT,
            user_session UUID
        );"

    docker exec -i $CONTAINER psql -U $DBUSER -d $DB \
        -c "\copy $table FROM STDIN WITH (FORMAT csv, HEADER true)" < "$file"
done