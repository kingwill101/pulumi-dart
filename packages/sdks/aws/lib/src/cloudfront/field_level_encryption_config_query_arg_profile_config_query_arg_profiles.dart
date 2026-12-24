// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_config_query_arg_profile_config_query_arg_profiles_item.dart';

class const FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfiles({
  final pulumi.Input<
    List<FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfilesItem>?
  >?
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfilesItem
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfilesItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          FieldLevelEncryptionConfigQueryArgProfileConfigQueryArgProfilesItem
              .fromMap,
        ),
      ),
    );
  }
}
