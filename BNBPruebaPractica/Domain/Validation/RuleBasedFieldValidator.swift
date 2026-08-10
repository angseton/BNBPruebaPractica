import Foundation

/// Generic `FieldValidating` implementation configured by a `FieldValidationRule`.
/// One reusable type covers celular / carnet / complemento instead of a bespoke
/// validator per field.
struct RuleBasedFieldValidator: FieldValidating {
    let rule: FieldValidationRule

    func sanitize(_ input: String) -> String {
        let allowedScalars = input.unicodeScalars.filter { rule.allowedCharacters.contains($0) }
        let capped = allowedScalars.prefix(rule.lengthRange.upperBound)
        return String(String.UnicodeScalarView(capped))
    }

    func validate(_ input: String) -> FieldValidationResult {
        if input.isEmpty {
            return rule.isRequired ? .invalid("\(rule.fieldLabel) es requerido") : .valid
        }

        guard input.unicodeScalars.allSatisfy({ rule.allowedCharacters.contains($0) }) else {
            return .invalid("\(rule.fieldLabel) contiene caracteres inválidos")
        }

        guard rule.lengthRange.contains(input.count) else {
            return .invalid("\(rule.fieldLabel) debe tener \(lengthDescription)")
        }

        return .valid
    }

    private var lengthDescription: String {
        if rule.lengthRange.lowerBound == rule.lengthRange.upperBound {
            return "\(rule.lengthRange.lowerBound) caracteres"
        }
        return "entre \(rule.lengthRange.lowerBound) y \(rule.lengthRange.upperBound) caracteres"
    }
}

extension RuleBasedFieldValidator {
    static var celular: Self {
        Self(rule: FieldValidationRule(allowedCharacters: .decimalDigits, lengthRange: 1...8, fieldLabel: "Número de celular"))
    }

    static var carnet: Self {
        Self(rule: FieldValidationRule(allowedCharacters: .decimalDigits, lengthRange: 1...10, fieldLabel: "Número de carnet"))
    }

    static var complemento: Self {
        Self(rule: FieldValidationRule(allowedCharacters: .alphanumerics, lengthRange: 2...2, fieldLabel: "Complemento", isRequired: false))
    }
}
