// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_config_content_type_profile_config_content_type_profiles_item.dart';

class const FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfiles({
  required final pulumi.Input<
    List<
      FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfilesItem
    >
  >
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          pulumi.Input.mapInputValue<
            List<
              FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfilesItem
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfilesItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          FieldLevelEncryptionConfigContentTypeProfileConfigContentTypeProfilesItem
              .fromMap,
        ),
      ),
    );
  }
}
