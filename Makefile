.PHONY: help gen run test clean build analyze format lint

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

gen: ## Generate code (freezed, json_serializable, retrofit, etc.)
	@echo "Generating code..."
	flutter packages pub run build_runner build --delete-conflicting-outputs

run: ## Run the app in debug mode
	@echo "Running app..."
	flutter run

test: ## Run tests
	@echo "Running tests..."
	flutter test

clean: ## Clean build artifacts
	@echo "Cleaning..."
	flutter clean
	flutter packages pub get

build: ## Build the app
	@echo "Building app..."
	flutter build apk --release

analyze: ## Run static analysis
	@echo "Running static analysis..."
	flutter analyze

format: ## Format code
	@echo "Formatting code..."
	dart format lib/ test/

lint: ## Run linting
	@echo "Running linting..."
	flutter packages pub run flutter_lints

deps: ## Get dependencies
	@echo "Getting dependencies..."
	flutter packages pub get

dev: ## Start development server
	@echo "Starting development server..."
	flutter run --hot

ios: ## Run on iOS simulator
	@echo "Running on iOS simulator..."
	flutter run -d ios

android: ## Run on Android emulator
	@echo "Running on Android emulator..."
	flutter run -d android

setup: ## Initial setup
	@echo "Setting up project..."
	flutter packages pub get
	flutter packages pub run build_runner build --delete-conflicting-outputs
	@echo "Setup complete!"

watch: ## Watch for changes and regenerate code
	@echo "Watching for changes..."
	flutter packages pub run build_runner watch --delete-conflicting-outputs
