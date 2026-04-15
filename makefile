PROTO_DIR=proto
GEN_DIR=$(PROTO_DIR)/gen

SERVER_DIR=server
CLIENT_DIR=client
GATEWAY_DIR=gateway

.PHONY: clean generate lint format swagger \
        run-server run-client run-gateway \
        dev build update-deps

clean:
	@echo "Cleaning previously generated files..."
	rm -rf $(GEN_DIR)

generate: clean
	@echo "Updating buf dependencies..."
	cd $(PROTO_DIR) && buf dep update

	@echo "Generating proto files..."
	cd $(PROTO_DIR) && buf generate

	@echo "Proto generation completed."

lint:
	cd $(PROTO_DIR) && buf lint

format:
	cd $(PROTO_DIR) && buf format -w

swagger:
	docker compose up -d
	@echo "Swagger UI → http://localhost:8081"

run-server:
	cd $(SERVER_DIR) && go run .

run-client:
	cd $(CLIENT_DIR) && go run .

run-gateway:
	cd $(GATEWAY_DIR) && go run .

dev:
	@echo "Starting all services..."
	$(MAKE) -j3 run-server run-gateway run-client

build:
	@echo "Building all services..."
	$(MAKE) -j3 build-server build-client build-gateway

build-server:
	cd $(SERVER_DIR) && go build -o server

build-client:
	cd $(CLIENT_DIR) && go build -o client

build-gateway:
	cd $(GATEWAY_DIR) && go build -o gateway

update-deps:
	@echo "Updating server deps..."
	cd $(SERVER_DIR) && go get -u ./... && go mod tidy

	@echo "Updating client deps..."
	cd $(CLIENT_DIR) && go get -u ./... && go mod tidy

	@echo "Updating gateway deps..."
	cd $(GATEWAY_DIR) && go get -u ./... && go mod tidy