// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This class represents additional info which Resource Providers pass when an error occurs.
class const AdditionalErrorInfoResponse({
  /// Additional information of the type of error.
  final pulumi.Input<dynamic>? info,

  /// Type of error (e.g. CustomerIntervention, PolicyViolation, SecurityViolation).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'info': ?info, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      info: pulumi.decodeOptionalInput(map['info'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
