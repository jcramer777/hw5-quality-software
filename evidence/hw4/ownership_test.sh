BASE=http://localhost:8000/api
J='Content-Type: application/json'
R=$RANDOM
curl -sf $BASE >/dev/null || { echo "Server not running. Start it with: cd ~/hw4-project/code/stage2 && bash run.sh"; exit 1; }

curl -s -X POST $BASE/register -H "$J" -d "{\"name\":\"Alice\",\"email\":\"alice$R@example.com\",\"password\":\"password123\"}" >/dev/null
curl -s -X POST $BASE/register -H "$J" -d "{\"name\":\"Bob\",\"email\":\"bob$R@example.com\",\"password\":\"password123\"}" >/dev/null
TA=$(curl -s -X POST $BASE/login -H "$J" -d "{\"email\":\"alice$R@example.com\",\"password\":\"password123\"}" | sed 's/.*"token":"\([^"]*\)".*/\1/')
TB=$(curl -s -X POST $BASE/login -H "$J" -d "{\"email\":\"bob$R@example.com\",\"password\":\"password123\"}" | sed 's/.*"token":"\([^"]*\)".*/\1/')
echo "Alice token: ${TA:0:6}...  Bob token: ${TB:0:6}..."

echo "--- Alice creates a task ---"
OUT=$(curl -s -X POST $BASE/tasks -H "$J" -H "Authorization: Bearer $TA" -d '{"title":"Alice private task","done":false,"category_id":1}')
echo "$OUT"
ID=$(echo "$OUT" | grep -o '"id":[0-9]*' | head -1 | cut -d: -f2)
echo "task id: $ID"

echo "--- Bob updates Alice's task ---"
curl -s -w "\nHTTP %{http_code}\n" -X PUT $BASE/tasks/$ID -H "$J" -H "Authorization: Bearer $TB" -d '{"title":"Changed by Bob","done":true,"category_id":1}'

echo "--- Bob deletes Alice's task ---"
curl -s -w "\nHTTP %{http_code}\n" -X DELETE $BASE/tasks/$ID -H "Authorization: Bearer $TB"
