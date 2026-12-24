// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRotationPolicyAttributes({
  /// The expiration time for the new key version. It should be in ISO8601 format. Eg: 'P90D', 'P1Y'.
  final pulumi.Input<String?>? expiryTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expiryTime': ?expiryTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
    );
  }
}
