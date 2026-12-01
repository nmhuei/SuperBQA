-- KEYS[1]: set key for team IPs
-- ARGV[1]: normalized client IP
-- ARGV[2]: max distinct IPs allowed
-- ARGV[3]: TTL in seconds

local key = KEYS[1]
local ip = ARGV[1]
local maxIps = tonumber(ARGV[2])
local ttl = tonumber(ARGV[3])

if redis.call('sismember', key, ip) == 1 then
  redis.call('expire', key, ttl)
  return 1
end

local count = redis.call('scard', key)
if count < maxIps then
  redis.call('sadd', key, ip)
  redis.call('expire', key, ttl)
  return 1
end

return 0
