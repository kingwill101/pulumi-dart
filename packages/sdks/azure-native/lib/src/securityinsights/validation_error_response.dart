// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an error encountered in the file during validation.
class const ValidationErrorResponse({
  /// A list of descriptions of the error.
  required final pulumi.Input<List<String>> errorMessages,

  /// The number of the record that has the error.
  final pulumi.Input<int?>? recordIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessages': errorMessages,
      'recordIndex': ?recordIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessages: pulumi.decodeInput(
        map['errorMessages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recordIndex: pulumi.decodeOptionalInput(
        map['recordIndex'],
        pulumi.decodeInt,
      ),
    );
  }
}
