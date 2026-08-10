import Testing
@testable import BNBPruebaPractica

struct RuleBasedFieldValidatorTests {

    // MARK: - Número de celular (max 8, digits only)

    @Test func celularSanitizeStripsNonDigitsAndCapsLength() {
        let validator = RuleBasedFieldValidator.celular
        #expect(validator.sanitize("71a23-4567890") == "71234567")
    }

    @Test func celularValidateAcceptsUpToEightDigits() {
        let validator = RuleBasedFieldValidator.celular
        #expect(validator.validate("71234567").isValid)
        #expect(validator.validate("7").isValid)
    }

    @Test func celularValidateRejectsEmptyOrTooLong() {
        let validator = RuleBasedFieldValidator.celular
        #expect(!validator.validate("").isValid)
        #expect(!validator.validate("712345678").isValid)
    }

    // MARK: - Número de carnet (max 10, digits only)

    @Test func carnetValidateAcceptsUpToTenDigits() {
        let validator = RuleBasedFieldValidator.carnet
        #expect(validator.validate("4123456789").isValid)
    }

    @Test func carnetValidateRejectsNonNumericInput() {
        let validator = RuleBasedFieldValidator.carnet
        let result = validator.validate("41A3456")
        #expect(!result.isValid)
        #expect(result.errorMessage != nil)
    }

    // MARK: - Complemento (exactly 2 characters, alphanumeric, no special chars)

    @Test func complementoSanitizeStripsSpecialCharactersAndCapsAtTwo() {
        let validator = RuleBasedFieldValidator.complemento
        #expect(validator.sanitize("1D#!extra") == "1D")
    }

    @Test func complementoValidateAcceptsExactlyTwoAlphanumericCharacters() {
        let validator = RuleBasedFieldValidator.complemento
        #expect(validator.validate("1D").isValid)
        #expect(validator.validate("AB").isValid)
    }

    @Test func complementoValidateAcceptsEmptyValueSinceItIsOptional() {
        let validator = RuleBasedFieldValidator.complemento
        #expect(validator.validate("").isValid)
    }

    @Test func complementoValidateRejectsWrongLengthOrSpecialCharacters() {
        let validator = RuleBasedFieldValidator.complemento
        #expect(!validator.validate("1").isValid)
        #expect(!validator.validate("1D2").isValid)
        #expect(!validator.validate("1#").isValid)
    }
}
