// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_key_properties_response.dart';

/// Result data returned by listVpnLinkConnectionDefaultSharedKey.
class const ListVpnLinkConnectionDefaultSharedKeyResult({
  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// Properties of the shared key.
  final SharedKeyPropertiesResponse? properties,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        SharedKeyPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
