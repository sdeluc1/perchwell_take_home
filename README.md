# Perchwell Engineering Take-Home

Welcome to the Perchwell take-home assignment!

# Requirements

Please see the requirements [here](https://github.com/RivingtonHoldings/engineering_take_home/blob/main/REQUIREMENTS.md).

# Sample requests

Here are some sample curl requests that can be run after running `rails db:seed`

GET

```
curl http://localhost:3000/api/v1/buildings
```

POST

```
curl -X POST http://localhost:3000/api/v1/buildings \
  -H "Content-Type: application/json" \
  -d '{
    "building": {
      "address": "123 Main St",
      "city": "New York",
      "state": "NY",
      "zip": "10001",
      "client_id": 1,
      "building_custom_field_values_attributes": [
        { "custom_field_id": 1, "value": "10" },
        { "custom_field_id": 2, "value": "Residential" },
        { "custom_field_id": 11, "value": "2" }
      ]
    }
  }'
```


PATCH (after running the POST above)

```
curl -X PATCH http://localhost:3000/api/v1/buildings/6 \
  -H "Content-Type: application/json" \
  -d '{
    "building": {
      "address": "456 Park Ave",
      "city": "New York",
      "state": "NY",
      "zip": "10022",
      "building_custom_field_values_attributes": [
        { "id": 11, "value": "12" },
        { "id": 12, "value": "Commercial" },
        { "id": 13, "value": "4" }
      ]
    }
  }'
  ```
