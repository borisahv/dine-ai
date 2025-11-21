include .env

generate-api-client:
	docker run --rm \
		-v ${PWD}:/local openapitools/openapi-generator-cli generate \
		-i ${API_URL}/swagger/yaml \
		-g typescript-axios \
		-o /local/packages/api-client
