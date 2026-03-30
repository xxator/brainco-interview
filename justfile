# Infrastructure Management
# LocalStack | Ollama | ChromaDB

# Default: show available commands
default:
    @just --list

# ── LocalStack ──────────────────────────────────────────

# Start LocalStack
up:
    docker compose up -d localstack
    @echo "Waiting for LocalStack to be ready..."
    @until curl -s http://localhost:4566/_localstack/health | grep -q '"running"'; do sleep 1; done
    @echo "LocalStack is ready!"
    just init

# Stop LocalStack
down:
    docker compose stop localstack

# Restart LocalStack
restart:
    just down
    just up

# Initialize LocalStack resources (S3 buckets, DynamoDB tables, SQS queues, etc.)
init:
    @echo "Initializing LocalStack resources..."
    bash localstack/init-aws.sh
    @echo "LocalStack resources initialized!"

# Show LocalStack status
status:
    @curl -s http://localhost:4566/_localstack/health | python3 -m json.tool 2>/dev/null || echo "LocalStack is not running"

# View LocalStack logs
logs:
    docker compose logs -f localstack

# Reset LocalStack (destroy and recreate)
reset:
    docker compose stop localstack && docker compose rm -f localstack
    docker compose up -d localstack
    @echo "Waiting for LocalStack to be ready..."
    @until curl -s http://localhost:4566/_localstack/health | grep -q '"running"'; do sleep 1; done
    just init
    @echo "LocalStack reset complete!"

# List all S3 buckets
s3-list:
    aws --endpoint-url=http://localhost:4566 s3 ls

# List all DynamoDB tables
dynamo-list:
    aws --endpoint-url=http://localhost:4566 dynamodb list-tables

# List all SQS queues
sqs-list:
    aws --endpoint-url=http://localhost:4566 sqs list-queues

# List all SNS topics
sns-list:
    aws --endpoint-url=http://localhost:4566 sns list-topics

# ── Ollama (Local LLM) ─────────────────────────────────

# Start Ollama
ollama-up:
    docker compose up -d ollama
    @echo "Waiting for Ollama to be ready..."
    @until curl -s http://localhost:11434/api/tags > /dev/null 2>&1; do sleep 1; done
    @echo "Ollama is ready!"

# Stop Ollama
ollama-down:
    docker compose stop ollama

# Show Ollama status
ollama-status:
    @curl -s http://localhost:11434/api/tags | python3 -m json.tool 2>/dev/null || echo "Ollama is not running"

# Pull a model (usage: just ollama-pull llama3.2)
ollama-pull model:
    docker compose exec ollama ollama pull {{model}}

# List downloaded models
ollama-list:
    docker compose exec ollama ollama list

# Ollama logs
ollama-logs:
    docker compose logs -f ollama

# ── ChromaDB (Vector Store) ────────────────────────────

# Start ChromaDB
chroma-up:
    docker compose up -d chromadb
    @echo "Waiting for ChromaDB to be ready..."
    @until curl -s http://localhost:8000/api/v1/heartbeat > /dev/null 2>&1; do sleep 1; done
    @echo "ChromaDB is ready!"

# Stop ChromaDB
chroma-down:
    docker compose stop chromadb

# Show ChromaDB status
chroma-status:
    @curl -s http://localhost:8000/api/v1/heartbeat | python3 -m json.tool 2>/dev/null || echo "ChromaDB is not running"

# List ChromaDB collections
chroma-list:
    @curl -s http://localhost:8000/api/v1/collections | python3 -m json.tool 2>/dev/null || echo "ChromaDB is not running"

# Reset ChromaDB (delete all data)
chroma-reset:
    docker compose stop chromadb && docker compose rm -f chromadb
    docker volume rm -f interview-boilerplate_chromadb_data 2>/dev/null || true
    just chroma-up

# ── All Services ───────────────────────────────────────

# Start all services (LocalStack + Ollama + ChromaDB)
up-all:
    docker compose up -d
    @echo "Waiting for all services..."
    @until curl -s http://localhost:4566/_localstack/health | grep -q '"running"'; do sleep 1; done
    @echo "LocalStack ✓"
    @until curl -s http://localhost:11434/api/tags > /dev/null 2>&1; do sleep 1; done
    @echo "Ollama ✓"
    @until curl -s http://localhost:8000/api/v1/heartbeat > /dev/null 2>&1; do sleep 1; done
    @echo "ChromaDB ✓"
    just init
    @echo "All services ready!"

# Stop all services
down-all:
    docker compose down

# Show status of all services
status-all:
    @echo "=== LocalStack ==="
    @curl -s http://localhost:4566/_localstack/health | python3 -m json.tool 2>/dev/null || echo "NOT RUNNING"
    @echo "\n=== Ollama ==="
    @curl -s http://localhost:11434/api/tags | python3 -c "import sys,json; d=json.load(sys.stdin); print('Running - Models:', ', '.join(m['name'] for m in d.get('models',[])) or 'none pulled')" 2>/dev/null || echo "NOT RUNNING"
    @echo "\n=== ChromaDB ==="
    @curl -s http://localhost:8000/api/v1/heartbeat | python3 -m json.tool 2>/dev/null || echo "NOT RUNNING"
