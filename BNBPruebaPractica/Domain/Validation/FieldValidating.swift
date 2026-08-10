import Foundation

enum FieldValidationResult: Equatable {
    case valid
    case invalid(String)

    var isValid: Bool { self == .valid }

    var errorMessage: String? {
        guard case .invalid(let message) = self else { return nil }
        return message
    }
}

/// A field-level validation rule: which characters are allowed, how long the value
/// may be, and the label used to build human-readable error messages.
struct FieldValidationRule {
    let allowedCharacters: CharacterSet
    let lengthRange: ClosedRange<Int>
    let fieldLabel: String
    let isRequired: Bool

    init(allowedCharacters: CharacterSet, lengthRange: ClosedRange<Int>, fieldLabel: String, isRequired: Bool = true) {
        self.allowedCharacters = allowedCharacters
        self.lengthRange = lengthRange
        self.fieldLabel = fieldLabel
        self.isRequired = isRequired
    }
}

protocol FieldValidating {
    /// Strips disallowed characters and caps length. Meant to be applied on every keystroke.
    func sanitize(_ input: String) -> String
    /// Full validation run when the user tries to submit the form.
    func validate(_ input: String) -> FieldValidationResult
}
