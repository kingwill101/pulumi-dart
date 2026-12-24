// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfilesItem({
  /// he content type for a field-level encryption content type-profile mapping. Valid value is `application/x-www-form-urlencoded`.
  required final pulumi.Input<String> contentType,

  /// The format for a field-level encryption content type-profile mapping. Valid value is `URLEncoded`.
  required final pulumi.Input<String> format,
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'format': format,
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
