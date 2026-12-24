// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_level_encryption_profile_encryption_entities_item.dart';

class const FieldLevelEncryptionProfileEncryptionEntities({
  final pulumi.Input<List<FieldLevelEncryptionProfileEncryptionEntitiesItem>?>?
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldLevelEncryptionProfileEncryptionEntitiesItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  FieldLevelEncryptionProfileEncryptionEntitiesItem,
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
          FieldLevelEncryptionProfileEncryptionEntitiesItem.fromMap,
        ),
      ),
    );
  }
}
