# Makefile for deploying Flutter web app to Github pages

# Update These Variables
BASE_HREF = "/crypto_calc_output/"
GITHUB_REPO = https://github.com/PPross/crypto_calc_output.git
BUILD_VERSION := $(shell grep 'version:' pubspec.yaml | awk '{print $$2}')

deploy-web:
	@echo Clean existing repository...
	flutter clean

	@echo Getting packages...
	flutter pub get

	@echo Building web...
	powershell -NoProfile -Command "flutter build web --release --base-href '$(BASE_HREF)'"


	@echo Deploying to git repository...
	cd build/web && git init
	cd build/web &&	git add .
	cd build/web && git commit -m "Deploy Version $(BUILD_VERSION)"
	cd build/web && git branch -M main
	cd build/web && git remote add origin $(GITHUB_REPO)
	cd build/web && git push -u --force origin main

	cd ../..
	@echo "$(GREEN)✔✔✔ Deployment completed successfully! ✔✔✔$(RESET)"
.PHONY: deploy-web
