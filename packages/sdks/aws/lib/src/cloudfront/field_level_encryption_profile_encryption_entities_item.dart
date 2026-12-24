// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_profile_encryption_entities_item_field_patterns.dart';

class const FieldLevelEncryptionProfileEncryptionEntitiesItem({
  /// Object that contains an attribute `items` that contains the list of field patterns in a field-level encryption content type profile specify the fields that you want to be encrypted.
  required final pulumi.Input<
    FieldLevelEncryptionProfileEncryptionEntitiesItemFieldPatterns
  >
  fieldPatterns,

  /// The provider associated with the public key being used for encryption.
  required final pulumi.Input<String> providerId,

  /// The public key associated with a set of field-level encryption patterns, to be used when encrypting the fields that match the patterns.
  required final pulumi.Input<String> publicKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldPatterns':
          pulumi.Input.mapInputValue<
            FieldLevelEncryptionProfileEncryptionEntitiesItemFieldPatterns,
            Map<String, dynamic>
          >(fieldPatterns, (value) => value.toMap()),
      'providerId': providerId,
      'publicKeyId': publicKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldPatterns: pulumi.decodeObjectInput(
        map['fieldPatterns'],
        FieldLevelEncryptionProfileEncryptionEntitiesItemFieldPatterns.fromMap,
      ),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      publicKeyId: pulumi.decodeInput(map['publicKeyId'], pulumi.decodeString),
    );
  }
}
