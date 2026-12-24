// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AssignmentPrincipal
class const AssignmentPrincipalResponse({
  /// The principal id being assigned to.
  required final pulumi.Input<String> principalId,

  /// Other metadata for the principal.
  final pulumi.Input<Map<String, String>?>? principalMetadata,

  /// The Type of the principal ID.
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'principalMetadata': ?principalMetadata,
      'principalType': principalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalMetadata: pulumi.decodeOptionalInput(
        map['principalMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
