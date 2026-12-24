// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The validation results. There's validation on package when it's created or updated.
class const PackageValidationResultResponse({
  /// Error information.
  required final pulumi.Input<List<String>> errors,

  /// Indicates whether the package passed the validation.
  required final pulumi.Input<bool> isValid,

  /// Validation name.
  required final pulumi.Input<String> validationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors': errors,
      'isValid': isValid,
      'validationName': validationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isValid: pulumi.decodeInput(map['isValid'], pulumi.decodeBool),
      validationName: pulumi.decodeInput(
        map['validationName'],
        pulumi.decodeString,
      ),
    );
  }
}
