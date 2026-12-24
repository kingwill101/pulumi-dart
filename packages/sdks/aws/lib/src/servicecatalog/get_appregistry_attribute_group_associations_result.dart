// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAppregistryAttributeGroupAssociations.
class const GetAppregistryAttributeGroupAssociationsResult({
  /// Set of attribute group IDs this application is associated with.
  final List<String>? attributeGroupIds,
  final String? id,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeGroupIds': ?attributeGroupIds,
      'id': ?id,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeGroupIds: pulumi.decodeOptional(
        map['attributeGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
