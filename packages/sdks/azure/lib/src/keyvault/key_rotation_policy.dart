// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_rotation_policy_automatic.dart';

class const KeyRotationPolicy({
  /// An `automatic` block as defined below.
  final pulumi.Input<KeyRotationPolicyAutomatic?>? automatic,

  /// Expire a Key Vault Key after given duration as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? expireAfter,

  /// Notify at a given duration before expiry as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? notifyBeforeExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatic':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicyAutomatic,
            Map<String, dynamic>
          >(automatic, (value) => value.toMap()),
      'expireAfter': ?expireAfter,
      'notifyBeforeExpiry': ?notifyBeforeExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatic: pulumi.decodeOptionalObjectInput(
        map['automatic'],
        KeyRotationPolicyAutomatic.fromMap,
      ),
      expireAfter: pulumi.decodeOptionalInput(
        map['expireAfter'],
        pulumi.decodeString,
      ),
      notifyBeforeExpiry: pulumi.decodeOptionalInput(
        map['notifyBeforeExpiry'],
        pulumi.decodeString,
      ),
    );
  }
}
