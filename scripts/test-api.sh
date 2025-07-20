#!/bin/bash

# CoolPi API Test Script

BASE_URL="${1:-http://localhost:8080}"

echo "🧪 Testing CoolPi API at $BASE_URL"
echo "=================================="

# Function to make API calls and show results
test_endpoint() {
    local method="$1"
    local endpoint="$2"
    local data="$3"
    local description="$4"
    
    echo ""
    echo "🔍 Testing: $description"
    echo "   $method $endpoint"
    
    if [ -n "$data" ]; then
        echo "   Data: $data"
        response=$(curl -s -X "$method" "$BASE_URL$endpoint" \
                      -H "Content-Type: application/json" \
                      -d "$data")
    else
        response=$(curl -s -X "$method" "$BASE_URL$endpoint")
    fi
    
    echo "   Response: $response"
}

# Test all endpoints
test_endpoint "GET" "/status" "" "Get system status"

test_endpoint "GET" "/temp" "" "Get current temperature"

test_endpoint "POST" "/fan/on" "" "Turn fan on"

test_endpoint "POST" "/fan/speed" '{"speed": 50}' "Set fan speed to 50%"

test_endpoint "POST" "/fan/speed" '{"speed": 75}' "Set fan speed to 75%"

test_endpoint "GET" "/status" "" "Check status after speed change"

test_endpoint "POST" "/temp/disable" "" "Disable temperature control"

test_endpoint "POST" "/fan/speed" '{"speed": 25}' "Set fan speed to 25%"

test_endpoint "POST" "/temp/enable" "" "Enable temperature control"

test_endpoint "POST" "/fan/off" "" "Turn fan off"

test_endpoint "GET" "/status" "" "Final status check"

echo ""
echo "🎉 API testing completed!"
echo ""
echo "💡 Tips:"
echo "   - Check the logs: docker logs coolpi-fan-controller"
echo "   - Monitor status: watch -n 2 'curl -s $BASE_URL/status | jq'"
echo "   - Test with different speeds: curl -X POST $BASE_URL/fan/speed -d '{\"speed\": 80}' -H 'Content-Type: application/json'"