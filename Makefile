APP_NAME = AutoSwitchMic
BUNDLE = $(APP_NAME).app
BINARY = auto_switch_mic
SRC = $(BINARY).swift

.PHONY: all clean install

all: $(BUNDLE)

$(BUNDLE): $(SRC) Info.plist
	swiftc $(SRC) \
		-framework AppKit \
		-framework CoreAudio \
		-framework ServiceManagement \
		-o $(BINARY)
	mkdir -p $(BUNDLE)/Contents/MacOS
	mv $(BINARY) $(BUNDLE)/Contents/MacOS/
	cp Info.plist $(BUNDLE)/Contents/
	codesign --force --sign - $(BUNDLE)

clean:
	rm -rf $(BUNDLE) $(BINARY)

install: $(BUNDLE)
	cp -R $(BUNDLE) /Applications/
	@echo "Installed to /Applications/$(BUNDLE)"
