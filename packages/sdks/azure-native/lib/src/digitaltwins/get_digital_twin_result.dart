// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'digital_twins_identity_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDigitalTwin.
class const GetDigitalTwinResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time when DigitalTwinsInstance was created.
  final String? createdTime,

  /// Api endpoint to work with DigitalTwinsInstance.
  final String? hostName,

  /// The resource identifier.
  final String? id,

  /// The managed identity for the DigitalTwinsInstance.
  final DigitalTwinsIdentityResponse? identity,

  /// Time when DigitalTwinsInstance was updated.
  final String? lastUpdatedTime,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The private endpoint connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The provisioning state.
  final String? provisioningState,

  /// Public network access for the DigitalTwinsInstance.
  final String? publicNetworkAccess,

  /// Metadata pertaining to creation and last modification of the DigitalTwinsInstance.
  final SystemDataResponse? systemData,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTime': ?createdTime,
      'hostName': ?hostName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'lastUpdatedTime': ?lastUpdatedTime,
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        DigitalTwinsIdentityResponse.fromMap,
      ),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
