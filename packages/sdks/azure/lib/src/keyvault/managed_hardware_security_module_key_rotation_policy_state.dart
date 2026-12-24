// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedHardwareSecurityModuleKeyRotationPolicy resources.
class const ManagedHardwareSecurityModuleKeyRotationPolicyState({
  /// Specify the expiration duration on a newly rotated key as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). The minimum duration is `P28D`.
  final pulumi.Input<String?>? expireAfter,

  /// The ID of the Managed HSM Key. Changing this forces a new Managed HSM Key rotation policy to be created.
  final pulumi.Input<String?>? managedHsmKeyId,

  /// Rotate automatically at a duration after key creation as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). Exactly one of `timeAfterCreation` or `timeBeforeExpiry` should be specified.
  final pulumi.Input<String?>? timeAfterCreation,

  /// Rotate automatically at a duration before key expiry as an [ISO 8601 duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). Exactly one of `timeAfterCreation` or `timeBeforeExpiry` should be specified.
  final pulumi.Input<String?>? timeBeforeExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireAfter': ?expireAfter,
      'managedHsmKeyId': ?managedHsmKeyId,
      'timeAfterCreation': ?timeAfterCreation,
      'timeBeforeExpiry': ?timeBeforeExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireAfter: pulumi.decodeOptionalInput(
        map['expireAfter'],
        pulumi.decodeString,
      ),
      managedHsmKeyId: pulumi.decodeOptionalInput(
        map['managedHsmKeyId'],
        pulumi.decodeString,
      ),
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
