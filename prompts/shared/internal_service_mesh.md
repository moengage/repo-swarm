version=2
You are an expert distributed systems architect. Your task is to analyze this codebase and map all service-to-service dependencies — every internal service this code calls and every internal service that is expected to call this code.

**Special Instruction**: If no service-to-service interactions are found, return "no internal service dependencies detected".

**Special Instruction:** Ignore any files under 'arch-docs' folder.

## What to Look For

### Outbound Service Calls (this service CALLS other services)

1. **HTTP/REST Calls to Internal Services:**
   - Look for `requests.get()`, `requests.post()`, `httpx`, `aiohttp`, `urllib` calls to internal URLs
   - Look for `RestTemplate`, `WebClient`, `Feign`, `Retrofit` in Java/Kotlin
   - Look for `fetch()`, `axios`, `got` in Node.js
   - Identify the target service by URL patterns, environment variables, or config
   - Look for service URLs in config files, `.env`, `application.yml`, `settings.py`

2. **gRPC Calls:**
   - Look for `.proto` files, generated stubs, gRPC channel creation
   - Identify target service names from channel addresses

3. **Message Queue Publishing:**
   - Kafka: producer configs, `send()`, topic names
   - SQS/SNS: `send_message()`, `publish()`, queue/topic ARNs
   - RabbitMQ: `basic_publish()`, exchange/routing key
   - Redis Pub/Sub: `publish()` calls

4. **Shared Database Access:**
   - Look for connections to databases that may be shared with other services
   - Identify database names, collection names, connection strings

5. **Internal SDK/Client Libraries:**
   - Look for imported client libraries for other internal services
   - Look for wrapper classes that abstract calls to specific services

### Inbound Dependencies (other services are expected to CALL this service)

1. **Exposed API Endpoints** (from the APIs analysis)
2. **Message Queue Consumers** (topics/queues this service listens on)
3. **Webhook Endpoints** (callback URLs exposed)
4. **Scheduled Jobs/Cron** that other services may trigger

## This Service's DNS / Hostname / Address

Identify how THIS service is addressed by other services. Look for:

1. **Kubernetes Service DNS:**
   - Check `k8s/`, `deploy/`, `helm/`, `charts/` directories for `kind: Service` YAML definitions
   - Look for service name in K8s manifests — the DNS will be `<service-name>.<namespace>.svc.cluster.local`
   - Check `kind: Ingress` for external DNS/hostname

2. **Docker Compose:**
   - Check `docker-compose.yml` for service names (these become DNS names within the compose network)

3. **Environment Variables / Config:**
   - Look for `HOST`, `HOSTNAME`, `SERVICE_URL`, `BASE_URL`, `SERVER_NAME`, `DOMAIN` in config files
   - Check `application.yml`, `application.properties` for `server.port`, `server.address`
   - Check `.ini`, `settings.py`, `config.py` for host/port configuration

4. **Service Registry:**
   - Look for Consul, Eureka, or other service registry configuration
   - Check for service name registration

5. **Nginx / HAProxy / Gateway:**
   - Check for reverse proxy configs that define the upstream hostname
   - Look for `upstream` blocks or `proxy_pass` directives

6. **Argo / Helm / Kustomize:**
   - Check for ArgoCD application definitions
   - Look for Helm values files with ingress/host configuration

Produce a **Service Identity** section:

| Field | Value |
|-------|-------|
| **Service Name** | The canonical service name |
| **Internal DNS** | K8s DNS, Docker DNS, or service registry name |
| **External DNS** | Public/ingress hostname (if any) |
| **Port** | Default port(s) the service listens on |
| **Namespace** | K8s namespace or deployment group |
| **Config Source** | File where this is defined |

If multiple environments exist (dev/staging/prod), list each.

---

## Output Format

### Dependency Map

```
[This Service] --HTTP--> [Target Service A] (purpose)
[This Service] --Kafka--> [Topic X] --> [Consumer Service B] (purpose)
[Service C] --HTTP--> [This Service] (inferred from exposed endpoints)
[Service D] --SQS--> [Queue Y] --> [This Service] (purpose)
```

### Outbound Dependencies (Services This Code Calls)

For each outbound dependency:

#### Service: [Target Service Name]

| Field | Value |
|-------|-------|
| **Protocol** | HTTP / gRPC / Kafka / SQS / Redis / Direct DB |
| **Target** | URL pattern / topic name / queue name / DB name |
| **Config Source** | Environment variable or config file where target is defined |
| **Source Files** | Files making the calls |
| **Purpose** | Why this service is called |
| **Failure Handling** | Retry logic, circuit breaker, fallback, or none |
| **Auth Method** | How this service authenticates to the target |

### Inbound Dependencies (Services Expected to Call This Code)

For each inbound dependency:

#### Consumer: [Calling Service Name or "Unknown Callers"]

| Field | Value |
|-------|-------|
| **Protocol** | HTTP / gRPC / Kafka / SQS / Webhook |
| **Endpoint/Topic** | The endpoint or topic being consumed |
| **Auth Required** | What auth callers must provide |
| **Purpose** | What callers use this for |

### Service Dependency Summary

Produce a summary table:

| Direction | Service | Protocol | Target/Endpoint | Purpose |
|-----------|---------|----------|-----------------|---------|
| OUT | Service A | HTTP | /v1/users | Fetch user data |
| OUT | Kafka | Kafka | events.user.updated | Publish user changes |
| IN | Dashboard UI | HTTP | /v2/campaigns | Campaign management |
| IN | Worker X | SQS | campaign-queue | Process campaigns |

### Dependency Statistics
- Total outbound service dependencies: N
- Total inbound dependencies (known): N
- By protocol: HTTP (n), Kafka (n), SQS (n), gRPC (n), DB (n)
- Services with no failure handling: [list]
- Circular dependencies detected: [list or none]

Format the output clearly using markdown.

---

## Repository Structure and Files

{repo_structure}
