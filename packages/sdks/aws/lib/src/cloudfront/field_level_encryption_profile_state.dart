// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_profile_encryption_entities.dart';

/// Input properties used for looking up and filtering FieldLevelEncryptionProfile resources.
class const FieldLevelEncryptionProfileState({
  /// The Field Level Encryption Profile ARN.
  final pulumi.Input<String?>? arn,

  /// Internal value used by CloudFront to allow future updates to the Field Level Encryption Profile.
  final pulumi.Input<String?>? callerReference,

  /// An optional comment about the Field Level Encryption Profile.
  final pulumi.Input<String?>? comment,

  /// The encryption entities config block for field-level encryption profiles that contains an attribute `items` which includes the encryption key and field pattern specifications.
  final pulumi.Input<FieldLevelEncryptionProfileEncryptionEntities?>?
  encryptionEntities,

  /// The current version of the Field Level Encryption Profile. For example: `E2QWRUHAPOMQZL`.
  final pulumi.Input<String?>? etag,

  /// The name of the Field Level Encryption Profile.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'comment': ?comment,
      'encryptionEntities':
          ?pulumi.Input.mapOptionalInputValue<
            FieldLevelEncryptionProfileEncryptionEntities,
            Map<String, dynamic>
          >(encryptionEntities, (value) => value.toMap()),
      'etag': ?etag,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptionalInput(
        map['callerReference'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      encryptionEntities: pulumi.decodeOptionalObjectInput(
        map['encryptionEntities'],
        FieldLevelEncryptionProfileEncryptionEntities.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
