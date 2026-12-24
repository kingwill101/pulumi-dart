// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The X12 validation override settings.
class const X12ValidationOverrideResponse({
  /// The value indicating whether to allow leading and trailing spaces and zeroes.
  required final pulumi.Input<bool> allowLeadingAndTrailingSpacesAndZeroes,

  /// The message id on which the validation settings has to be applied.
  required final pulumi.Input<String> messageId,

  /// The trailing separator policy.
  required final pulumi.Input<String> trailingSeparatorPolicy,

  /// The value indicating whether to trim leading and trailing spaces and zeroes.
  required final pulumi.Input<bool> trimLeadingAndTrailingSpacesAndZeroes,

  /// The value indicating whether to validate character Set.
  required final pulumi.Input<bool> validateCharacterSet,

  /// The value indicating whether to validate EDI types.
  required final pulumi.Input<bool> validateEDITypes,

  /// The value indicating whether to validate XSD types.
  required final pulumi.Input<bool> validateXSDTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowLeadingAndTrailingSpacesAndZeroes':
          allowLeadingAndTrailingSpacesAndZeroes,
      'messageId': messageId,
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
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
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
