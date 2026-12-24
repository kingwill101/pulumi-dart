// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'linked_service_props_response.dart';

/// Result data returned by getLinkedService.
class const GetLinkedServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ResourceId of the link of the linked service.
  final String? id,

  /// Identity for the resource.
  final IdentityResponse? identity,

  /// location of the linked service.
  final String? location,

  /// Friendly name of the linked service.
  final String? name,

  /// LinkedService specific properties.
  final LinkedServicePropsResponse? properties,

  /// Resource type of linked service.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        LinkedServicePropsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
