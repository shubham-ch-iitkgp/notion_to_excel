curl 'https://api.notion.com/v1/pages' \
--header 'Authorization: Bearer ntn_KT753596206aGt89p8ypn0DNWJJaictUhyUWq8lEwPhaeT' \
--header 'Notion-Version: 2025-09-03' \
--header 'Content-Type: application/json' \
--header 'Cookie: __cf_bm=tU5RwTpd7w7KKiXByDDeOCZ288_ca99EXcfn19MqesA-1759676838-1.0.1.1-ok0wpWMJ4Z1nzMweuRsb_tvzNzvdtTXaPPtGhHLP6MFiBOM1qPBv7jY.xchu9WF0yzbs_0OFNJEnR6_6yWv6qHogOSgHsT8IRemtSTkqXR4; _cfuvid=ksFJbghWhPn6xg5ubH7rGsd7w_P7thD2deSwbAy9xMM-1759675906127-0.0.1.1-604800000' \
--data '{
    "parent":{"database_id":"27d02cea-f72e-819c-a9c2-d8ea5a86629c"},
    "properties":{
      "Trade #":{"title":[{"text":{"content":"0"}}]},
      "Opened":{"date":{"start":"2025-10-05T21:00:00+05:30"}},
      "R":{"number":2},
      "Position":{"select":{"name":"LONG"}},
      "SL Size":{"number":5},
      "Status":{"select":{"name":"Win"}},
      "Valid":{"select":{"name":"No"}},
      "Phase":{"select":{"name":"A2"}}
    }
  }'