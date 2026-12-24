// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_list_filter.dart';
import 'get_zero_trust_list_item.dart';

/// Result data returned by getZeroTrustList.
class const GetZeroTrustListResult({
  final String? accountId,
  final String? createdAt,
  final String? description,
  final GetZeroTrustListFilter? filter,
  final String? id,
  final List<GetZeroTrustListItem>? items,
  final double? listCount,
  final String? listId,
  final String? name,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZeroTrustListItem, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'listCount': ?listCount,
      'listId': ?listId,
      'name': ?name,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustListFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(value, GetZeroTrustListItem.fromMap),
      ),
      listCount: pulumi.decodeOptional(map['listCount'], pulumi.decodeNumber),
      listId: pulumi.decodeOptional(map['listId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
