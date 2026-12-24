// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_interface.dart';

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// Attributes of the Endpoint.
  final Map<String, String>? attributes,

  /// Create time.
  final String? createTime,

  /// The description of the Endpoint.
  final String? description,

  /// The display name of the Endpoint.
  final String? displayName,
  final String? endpointId,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The connection details for the Endpoint.
  final List<GetEndpointInterface>? interfaces,
  final String? location,
  final String? project,

  /// Update time.
  final String? updateTime,

  /// The URN of the Endpoint.
  final String? urn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'endpointId': ?endpointId,
      'filter': ?filter,
      'id': ?id,
      'interfaces': ?switch (interfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEndpointInterface, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'project': ?project,
      'updateTime': ?updateTime,
      'urn': ?urn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptional(map['endpointId'], pulumi.decodeString),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaces: pulumi.decodeOptional(
        map['interfaces'],
        (value) => pulumi.decodeObjectList(value, GetEndpointInterface.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      urn: pulumi.decodeOptional(map['urn'], pulumi.decodeString),
    );
  }
}
