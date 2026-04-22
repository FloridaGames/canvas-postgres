# Klutch-deployable Redis 7 for Canvas LMS cache + sessions
FROM redis:7-alpine

EXPOSE 6379

# Reasonable defaults for Canvas: 512mb cache, allkeys-lru eviction
CMD ["redis-server", "--maxmemory", "512mb", "--maxmemory-policy", "allkeys-lru", "--save", "", "--appendonly", "no"]
