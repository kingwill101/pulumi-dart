// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_association_properties_expanded_response.dart';

/// Result data returned by getPrivateLinkAssociation.
class const GetPrivateLinkAssociationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The plaResourceID.
  final String? id,

  /// The pla name.
  final String? name,

  /// The private link association properties.
  final PrivateLinkAssociationPropertiesExpandedResponse? properties,

  /// The operation type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        PrivateLinkAssociationPropertiesExpandedResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
