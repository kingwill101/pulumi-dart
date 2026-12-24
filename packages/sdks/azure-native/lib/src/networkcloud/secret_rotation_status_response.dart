// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_archive_reference_response.dart';

class const SecretRotationStatusResponse({
  /// The maximum number of days the secret may be used before it must be changed.
  required final pulumi.Input<double> expirePeriodDays,

  /// The date and time when the secret was last changed.
  required final pulumi.Input<String> lastRotationTime,

  /// The number of days a secret exists before rotations will be attempted.
  required final pulumi.Input<double> rotationPeriodDays,

  /// The reference to the secret in a key vault.
  required final pulumi.Input<SecretArchiveReferenceResponse>
  secretArchiveReference,

  /// The type name used to identify the purpose of the secret.
  required final pulumi.Input<String> secretType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirePeriodDays': expirePeriodDays,
      'lastRotationTime': lastRotationTime,
      'rotationPeriodDays': rotationPeriodDays,
      'secretArchiveReference':
          pulumi.Input.mapInputValue<
            SecretArchiveReferenceResponse,
            Map<String, dynamic>
          >(secretArchiveReference, (value) => value.toMap()),
      'secretType': secretType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirePeriodDays: pulumi.decodeInput(
        map['expirePeriodDays'],
        pulumi.decodeNumber,
      ),
      lastRotationTime: pulumi.decodeInput(
        map['lastRotationTime'],
        pulumi.decodeString,
      ),
      rotationPeriodDays: pulumi.decodeInput(
        map['rotationPeriodDays'],
        pulumi.decodeNumber,
      ),
      secretArchiveReference: pulumi.decodeObjectInput(
        map['secretArchiveReference'],
        SecretArchiveReferenceResponse.fromMap,
      ),
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
    );
  }
}
