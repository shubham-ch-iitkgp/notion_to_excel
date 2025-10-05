import os
import pandas as pd
from notion_client import Client

notion = Client(auth=os.environ["NOTION_TOKEN"])
DB = "27d02cea-f72e-819c-a9c2-d8ea5a86629c"

def fetch(db_id):
    rows, cursor = [], None
    while True:
        query_params = {"page_size": 100}
        if cursor:
            query_params["start_cursor"] = cursor
        response = notion.databases.query(database_id=db_id, **query_params)
        for page in response["results"]:
            props = page["properties"]
            rows.append({
                "Trade #": "".join(t["plain_text"] for t in props["Trade #"]["title"]),
                "Opened": props["Opened"]["date"]["start"] if props["Opened"]["date"] else None,
                "R": props["R"]["number"],
                "Position": props["Position"]["select"]["name"] if props["Position"]["select"] else None,
                "SL Size": props["SL Size"]["number"],
                "Status": props["Status"]["select"]["name"] if props["Status"]["select"] else None,
                "Valid": props["Valid"]["select"]["name"] if props["Valid"]["select"] else None,
                "Phase": props["Phase"]["select"]["name"] if props["Phase"]["select"] else None,
                "id": page["id"],
                "last_edited_time": page["last_edited_time"],
            })
        if not response.get("has_more"):
            break
        cursor = response["next_cursor"]
    return pd.DataFrame(rows)

if __name__ == "__main__":
    df = fetch(DB)
    df.to_excel("trades_taken.xlsx", index=False, engine="xlsxwriter")