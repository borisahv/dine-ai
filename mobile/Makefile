include .env

generate-api-client:
	docker run --rm \
		-v ${PWD}:/local openapitools/openapi-generator-cli generate \
		-i ${API_URL}/swagger/yaml \
		--additional-properties=pubName=api_client,serializationLibrary=built_value \
		-g dart-dio \
		-o /local/packages/api_client
	cd packages/api_client && fvm dart pub get
	cd packages/api_client && fvm dart pub run build_runner build --delete-conflicting-outputs

build-runner:
	fvm flutter pub run build_runner build --delete-conflicting-outputs

splash-screen:
	fvm flutter pub run flutter_native_splash:create

pub-get:
	fvm flutter pub get

run:
	fvm flutter run --dart-define-from-file=.env

run-release:
	fvm flutter run --release --dart-define-from-file=.env

clean:
	fvm flutter clean && fvm flutter packages pub run build_runner clean

lint:
	fvm dart fix --apply
	fvm dart format lib
