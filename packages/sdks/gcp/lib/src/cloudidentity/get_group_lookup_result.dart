// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_lookup_group_key.dart';

/// Result data returned by getGroupLookup.
class const GetGroupLookupResult({
  final GetGroupLookupGroupKey? groupKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Resource name of the Group in the format: groups/{group_id}, where `groupId` is the unique ID assigned to the Group.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupKey': ?groupKey?.toMap(),
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupKey: pulumi.decodeNullableObject(
        map['groupKey'],
        GetGroupLookupGroupKey.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
