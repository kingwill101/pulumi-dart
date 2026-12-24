// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_entities_item.dart';

/// Result data returned by getTableEntities.
class const GetTableEntitiesResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of `items` blocks as defined below.
  final List<GetTableEntitiesItem>? items,
  final List<String>? selects,
  final String? storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableEntitiesItem, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'selects': ?selects,
      'storageTableId': ?storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(value, GetTableEntitiesItem.fromMap),
      ),
      selects: pulumi.decodeOptional(
        map['selects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageTableId: pulumi.decodeOptional(
        map['storageTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
