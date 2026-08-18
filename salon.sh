#! /bin/bash

echo -e "\n~~~~~ MY SALON ~~~~~\n"

SERVICES=$(
  psql --username=freecodecamp --dbname=salon -tA -c \
  "SELECT service_id, name FROM services ORDER BY service_id"
)

while true
do
  echo "$SERVICES" | while IFS='|' read SERVICE_ID SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME"
  done

  echo -e "\nEnter the service ID:"
  read SERVICE_ID_SELECTED

  SERVICE_NAME_SELECTED=$(
    psql --username=freecodecamp --dbname=salon -tA -c \
    "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED"
  )

  if [[ -n "$SERVICE_NAME_SELECTED" ]]
  then
    break
  fi
done

echo -e "\nEnter your phone number:"
read CUSTOMER_PHONE

CUSTOMER_NAME=$(
  psql --username=freecodecamp --dbname=salon -tA -c \
  "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'"
)

if [[ -z "$CUSTOMER_NAME" ]]
then
  echo -e "\nEnter your name:"
  read CUSTOMER_NAME

  psql --username=freecodecamp --dbname=salon -c \
  "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE', '$CUSTOMER_NAME')"
fi

CUSTOMER_ID=$(
  psql --username=freecodecamp --dbname=salon -tA -c \
  "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'"
)

echo -e "\nEnter the time for your appointment:"
read SERVICE_TIME

psql --username=freecodecamp --dbname=salon -c \
"INSERT INTO appointments(customer_id, service_id, time)
 VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')"

echo "I have put you down for a $SERVICE_NAME_SELECTED at $SERVICE_TIME, $CUSTOMER_NAME."