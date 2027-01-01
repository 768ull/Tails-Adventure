#!/bin/sh
set -eu

TEMPLATE_PATH=../external/SDL/android-project
SDL_LAYER_PATH=app/src/main/java/org/libsdl/app

# Generate SDL Android glue and Gradle wrapper from the pinned SDL submodule.
rm -rf "$SDL_LAYER_PATH"
mkdir -p "$SDL_LAYER_PATH"
cp -R "$TEMPLATE_PATH/$SDL_LAYER_PATH" "$SDL_LAYER_PATH/.."

rm -rf gradle
rm -f gradlew gradlew.bat
mkdir -p gradle
cp -R "$TEMPLATE_PATH/gradle/." gradle/
cp "$TEMPLATE_PATH/gradlew" ./gradlew
cp "$TEMPLATE_PATH/gradlew.bat" ./gradlew.bat
chmod +x ./gradlew

rm -f ../assets/gamecontrollerdb.txt
cp ../external/SDL_GameControllerDB/gamecontrollerdb.txt ../assets/
