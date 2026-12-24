// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustAccessKeyConfiguration resources.
class const ZeroTrustAccessKeyConfigurationState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The number of days until the next key rotation.
  final pulumi.Input<double?>? daysUntilNextRotation,

  /// The number of days between key rotations.
  final pulumi.Input<double?>? keyRotationIntervalDays,

  /// The timestamp of the previous key rotation.
  final pulumi.Input<String?>? lastKeyRotationAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'daysUntilNextRotation': ?daysUntilNextRotation,
      'keyRotationIntervalDays': ?keyRotationIntervalDays,
      'lastKeyRotationAt': ?lastKeyRotationAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      daysUntilNextRotation: pulumi.decodeOptionalInput(
        map['daysUntilNextRotation'],
        pulumi.decodeNumber,
      ),
      keyRotationIntervalDays: pulumi.decodeOptionalInput(
        map['keyRotationIntervalDays'],
        pulumi.decodeNumber,
      ),
      lastKeyRotationAt: pulumi.decodeOptionalInput(
        map['lastKeyRotationAt'],
        pulumi.decodeString,
      ),
    );
  }
}
