#import "SpmTestPlugin.h"
@import KeychainAccess;

@implementation SpmTestPlugin

- (void)echo:(CDVInvokedUrlCommand*)command {
    NSString* message = [command.arguments objectAtIndex:0];

    // Use KeychainAccess to prove the SPM dependency is linked
    Keychain *keychain = [[Keychain alloc] initWithService:@"com.test.spmtest"];

    CDVPluginResult* result = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsString:message];
    [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
}

@end
