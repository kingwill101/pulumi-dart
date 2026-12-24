// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_tag_values_value.dart';

/// Result data returned by getTagValues.
class const GetTagValuesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the new TagValue's parent TagKey. Must be of the form tagKeys/{tag_key_id}.
  final String? parent,
  final List<GetTagValuesValue>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parent': ?parent,
      'values': ?switch (values) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTagValuesValue, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      values: pulumi.decodeOptional(
        map['values'],
        (value) => pulumi.decodeObjectList(value, GetTagValuesValue.fromMap),
      ),
    );
  }
}
