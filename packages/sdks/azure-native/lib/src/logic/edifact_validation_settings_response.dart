// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact agreement validation settings.
class const EdifactValidationSettingsResponse({
  /// The value indicating whether to allow leading and trailing spaces and zeroes.
  required final pulumi.Input<bool> allowLeadingAndTrailingSpacesAndZeroes,

  /// The value indicating whether to check for duplicate group control number.
  required final pulumi.Input<bool> checkDuplicateGroupControlNumber,

  /// The value indicating whether to check for duplicate interchange control number.
  required final pulumi.Input<bool> checkDuplicateInterchangeControlNumber,

  /// The value indicating whether to check for duplicate transaction set control number.
  required final pulumi.Input<bool> checkDuplicateTransactionSetControlNumber,

  /// The validity period of interchange control number.
  required final pulumi.Input<int> interchangeControlNumberValidityDays,

  /// The trailing separator policy.
  required final pulumi.Input<String> trailingSeparatorPolicy,

  /// The value indicating whether to trim leading and trailing spaces and zeroes.
  required final pulumi.Input<bool> trimLeadingAndTrailingSpacesAndZeroes,

  /// The value indicating whether to validate character set in the message.
  required final pulumi.Input<bool> validateCharacterSet,

  /// The value indicating whether to Whether to validate EDI types.
  required final pulumi.Input<bool> validateEDITypes,

  /// The value indicating whether to Whether to validate XSD types.
  required final pulumi.Input<bool> validateXSDTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowLeadingAndTrailingSpacesAndZeroes':
          allowLeadingAndTrailingSpacesAndZeroes,
      'checkDuplicateGroupControlNumber': checkDuplicateGroupControlNumber,
      'checkDuplicateInterchangeControlNumber':
          checkDuplicateInterchangeControlNumber,
      'checkDuplicateTransactionSetControlNumber':
          checkDuplicateTransactionSetControlNumber,
      'interchangeControlNumberValidityDays':
          interchangeControlNumberValidityDays,
      'trailingSeparatorPolicy': trailingSeparatorPolicy,
      'trimLeadingAndTrailingSpacesAndZeroes':
          trimLeadingAndTrailingSpacesAndZeroes,
      'validateCharacterSet': validateCharacterSet,
      'validateEDITypes': validateEDITypes,
      'validateXSDTypes': validateXSDTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowLeadingAndTrailingSpacesAndZeroes: pulumi.decodeInput(
        map['allowLeadingAndTrailingSpacesAndZeroes'],
        pulumi.decodeBool,
      ),
      checkDuplicateGroupControlNumber: pulumi.decodeInput(
        map['checkDuplicateGroupControlNumber'],
        pulumi.decodeBool,
      ),
      checkDuplicateInterchangeControlNumber: pulumi.decodeInput(
        map['checkDuplicateInterchangeControlNumber'],
        pulumi.decodeBool,
      ),
      checkDuplicateTransactionSetControlNumber: pulumi.decodeInput(
        map['checkDuplicateTransactionSetControlNumber'],
        pulumi.decodeBool,
      ),
      interchangeControlNumberValidityDays: pulumi.decodeInput(
        map['interchangeControlNumberValidityDays'],
        pulumi.decodeInt,
      ),
      trailingSeparatorPolicy: pulumi.decodeInput(
        map['trailingSeparatorPolicy'],
        pulumi.decodeString,
      ),
      trimLeadingAndTrailingSpacesAndZeroes: pulumi.decodeInput(
        map['trimLeadingAndTrailingSpacesAndZeroes'],
        pulumi.decodeBool,
      ),
      validateCharacterSet: pulumi.decodeInput(
        map['validateCharacterSet'],
        pulumi.decodeBool,
      ),
      validateEDITypes: pulumi.decodeInput(
        map['validateEDITypes'],
        pulumi.decodeBool,
      ),
      validateXSDTypes: pulumi.decodeInput(
        map['validateXSDTypes'],
        pulumi.decodeBool,
      ),
    );
  }
}
