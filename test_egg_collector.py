# INIEGO HUB - Egg Collector Test
# Tests newest egg priority.

eggs = [
    {"name": "Egg A", "release_order": 1, "distance": 5, "available": True},
    {"name": "Egg B", "release_order": 3, "distance": 30, "available": True},
    {"name": "Egg C", "release_order": 2, "distance": 10, "available": True},
    {"name": "Egg D", "release_order": 3, "distance": 12, "available": True},
    {"name": "Egg E", "release_order": 5, "distance": 8, "available": False},
]

available = [egg for egg in eggs if egg["available"]]

selected = sorted(
    available,
    key=lambda egg: (-egg["release_order"], egg["distance"])
)[0]

print("\n===== INIEGO HUB EGG COLLECTOR =====")
print("Priority: NEWEST EGG FIRST\n")

for egg in eggs:
    state = "AVAILABLE" if egg["available"] else "LOCKED"
    print(
        f'{egg["name"]}: Release={egg["release_order"]}, '
        f'Distance={egg["distance"]}, Status={state}'
    )

print("\n===== RESULT =====")
print("Selected egg:", selected["name"])
print("Release order:", selected["release_order"])
print("Distance:", selected["distance"], "studs")

assert selected["name"] == "Egg D"

print("\nTEST PASSED!")
print("Newest available egg selected correctly.")
