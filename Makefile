.PHONY: generate

PROTO_DIR = proto
OUT_DIR = gen/go
PROTO_FILE = $(PROTO_DIR)/sso/sso.proto

generate:
	protoc -I $(PROTO_DIR) $(PROTO_FILE) \
		--go_out=$(OUT_DIR) --go_opt=paths=source_relative \
		--go-grpc_out=$(OUT_DIR) --go-grpc_opt=paths=source_relative