import KeychainAccess

@objc(SpmTestPlugin)
class SpmTestPlugin: CDVPlugin {
    @objc func echo(_ command: CDVInvokedUrlCommand) {
        let message = command.arguments[0] as? String ?? ""

        // Use KeychainAccess to prove the SPM dependency is linked
        let keychain = Keychain(service: "com.test.spmtest")
        try? keychain.set(message, key: "lastEcho")

        let result = CDVPluginResult(status: .ok, messageAs: message)
        commandDelegate.send(result, callbackId: command.callbackId)
    }
}
