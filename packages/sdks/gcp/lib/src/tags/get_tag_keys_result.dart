// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tag_keys_key.dart';

/// Result data returned by getTagKeys.
class const GetTagKeysResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetTagKeysKey>? keys,

  /// The resource name of the TagKey's parent. A TagKey can be parented by an Orgination or a Project.
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keys': ?switch (keys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTagKeysKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) => pulumi.decodeObjectList(value, GetTagKeysKey.fromMap),
      ),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
