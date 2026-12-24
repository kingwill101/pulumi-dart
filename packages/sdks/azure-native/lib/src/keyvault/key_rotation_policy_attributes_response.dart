// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyRotationPolicyAttributesResponse({
  /// Creation time in seconds since 1970-01-01T00:00:00Z.
  required final pulumi.Input<double> created,

  /// The expiration time for the new key version. It should be in ISO8601 format. Eg: 'P90D', 'P1Y'.
  final pulumi.Input<String?>? expiryTime,

  /// Last updated time in seconds since 1970-01-01T00:00:00Z.
  required final pulumi.Input<double> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'expiryTime': ?expiryTime,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeNumber),
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeNumber),
    );
  }
}
