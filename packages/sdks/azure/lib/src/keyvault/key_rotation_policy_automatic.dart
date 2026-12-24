// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRotationPolicyAutomatic({
  /// Rotate automatically at a duration after create as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? timeAfterCreation,

  /// Rotate automatically at a duration before expiry as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? timeBeforeExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timeAfterCreation': ?timeAfterCreation,
      'timeBeforeExpiry': ?timeBeforeExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeAfterCreation: pulumi.decodeOptionalInput(
        map['timeAfterCreation'],
        pulumi.decodeString,
      ),
      timeBeforeExpiry: pulumi.decodeOptionalInput(
        map['timeBeforeExpiry'],
        pulumi.decodeString,
      ),
    );
  }
}
