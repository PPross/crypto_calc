# crypto_calc

A new Flutter project.

## Deploying

flutter clean
flutter pub get

flutter build web --base-href /crypto_calc_output/ --release

cd build/web
git init
git add .
git commit -m "Deploy 1"
git branch -M main
git remote add origin https://github.com/PPross/crypto_calc_output.git
git push -u origin main

When Deploying a Second time
flutter clean --> in build/web?
flutter pub get --> im main also cd ../..

flutter build web --base-href /crypto_calc_output/ --release

cd build/web
git init
git add .
git commit -m "Deploy 2"
git branch -M main
git remote add origin https://github.com/PPross/crypto_calc_output.git
git push -u --force origin main
