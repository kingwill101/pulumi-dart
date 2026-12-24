// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_profile_encryption_entities.dart';

/// {@template pulumi_cloudfront_field_level_encryption_profile_field_level_encryption_profile_args_doc}
/// The set of arguments for FieldLevelEncryptionProfile.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_field_level_encryption_profile_field_level_encryption_profile_args_doc}
class const FieldLevelEncryptionProfileArgs({
  /// An optional comment about the Field Level Encryption Profile.
  final pulumi.Input<String?>? comment,

  /// The encryption entities config block for field-level encryption profiles that contains an attribute `items` which includes the encryption key and field pattern specifications.
  required final pulumi.Input<FieldLevelEncryptionProfileEncryptionEntities>
  encryptionEntities,

  /// The name of the Field Level Encryption Profile.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'encryptionEntities':
          pulumi.Input.mapInputValue<
            FieldLevelEncryptionProfileEncryptionEntities,
            Map<String, dynamic>
          >(encryptionEntities, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      encryptionEntities: pulumi.decodeObjectInput(
        map['encryptionEntities'],
        FieldLevelEncryptionProfileEncryptionEntities.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
