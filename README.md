# MarketplaceKit

A stub implementation of MarketplaceKit.framework designed to prevent crashes when running iOS apps on macOS due to the absence of MarketplaceKit.framework.

Usage

1. Place MarketplaceKit.framework in the Frameworks directory of the IPA.
2. Use install_name_tool to replace the original framework path with the bundled framework:
	```
	install_name_tool -change /System/Library/Frameworks/MarketplaceKit.framework/MarketplaceKit @rpath/MarketplaceKit.framework/MarketplaceKit YOUR_EXECUTABLE_PATH
	```
3. Re-sign the executable.