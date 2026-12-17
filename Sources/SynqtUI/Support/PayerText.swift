@_spi(SynqtAddon) import SynqtCore

// Payer-facing wording for the API models. It lives with the sheet because it needs the sheet's strings and forms.

extension DirectPaymentMethod {
    /// The payer-facing name, in the phone's language where the SDK has a translation.
    public var name: String { methodName(code)! }
}

extension PaymentOption {
    /// The payer-facing name in the phone's language, or nil for methods the sheet does not support.
    public var name: String? { methodName(code) }
}

extension FailureReason {
    /// What to tell the payer, in the phone's language where the SDK has a translation.
    public var payerMessage: String { text(payerMessageKey(code) ?? "synqt_failure_general") }
}

/// Payer-facing wording (a string key) for SYNQT codes whose own description is meant for the merchant.
func payerMessageKey(_ code: String) -> String? { failureMessages[code] }
