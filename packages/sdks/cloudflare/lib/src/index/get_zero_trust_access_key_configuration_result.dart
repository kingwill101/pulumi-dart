// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessKeyConfiguration.
class const GetZeroTrustAccessKeyConfigurationResult({
  /// Identifier.
  final String? accountId,

  /// The number of days until the next key rotation.
  final double? daysUntilNextRotation,

  /// Identifier.
  final String? id,

  /// The number of days between key rotations.
  final double? keyRotationIntervalDays,

  /// The timestamp of the previous key rotation.
  final String? lastKeyRotationAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'daysUntilNextRotation': ?daysUntilNextRotation,
      'id': ?id,
      'keyRotationIntervalDays': ?keyRotationIntervalDays,
      'lastKeyRotationAt': ?lastKeyRotationAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      daysUntilNextRotation: pulumi.decodeOptional(
        map['daysUntilNextRotation'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyRotationIntervalDays: pulumi.decodeOptional(
        map['keyRotationIntervalDays'],
        pulumi.decodeNumber,
      ),
      lastKeyRotationAt: pulumi.decodeOptional(
        map['lastKeyRotationAt'],
        pulumi.decodeString,
      ),
    );
  }
}
