APP_NAME = 问春风
APP_BUNDLE = $(APP_NAME).app
MACOS_DIR = $(APP_BUNDLE)/Contents/MacOS
RESOURCES_DIR = $(APP_BUNDLE)/Contents/Resources
TARGET_ARCH = $(shell uname -m)

all: bundle

build:
	swiftc SpringBreezeApp.swift ContentView.swift Quotes.swift -o $(APP_NAME) -target $(TARGET_ARCH)-apple-macosx13.0

bundle: build
	mkdir -p $(MACOS_DIR)
	mkdir -p $(RESOURCES_DIR)
	cp $(APP_NAME) $(MACOS_DIR)/
	cp Info.plist $(APP_BUNDLE)/Contents/
	rm $(APP_NAME)

clean:
	rm -rf $(APP_BUNDLE)
