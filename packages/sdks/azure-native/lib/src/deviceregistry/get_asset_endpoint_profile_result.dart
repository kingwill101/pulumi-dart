// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_endpoint_profile_status_response.dart';
import 'authentication_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAssetEndpointProfile.
class const GetAssetEndpointProfileResult({
  /// Stringified JSON that contains connectivity type specific further configuration (e.g. OPC UA, Modbus, ONVIF).
  final String? additionalConfiguration,

  /// Defines the client authentication mechanism to the server.
  final AuthenticationResponse? authentication,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Reference to a discovered asset endpoint profile. Populated only if the asset endpoint profile has been created from discovery flow. Discovered asset endpoint profile name must be provided.
  final String? discoveredAssetEndpointProfileRef,

  /// Defines the configuration for the connector type that is being used with the endpoint profile.
  final String? endpointProfileType,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Read only object to reflect changes that have occurred on the Edge. Similar to Kubernetes status property for custom resources.
  final AssetEndpointProfileStatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The local valid URI specifying the network address/DNS name of a southbound device. The scheme part of the targetAddress URI specifies the type of the device. The additionalConfiguration field holds further connector type specific configuration.
  final String? targetAddress,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Globally unique, immutable, non-reusable id.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'authentication': ?authentication?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'discoveredAssetEndpointProfileRef': ?discoveredAssetEndpointProfileRef,
      'endpointProfileType': ?endpointProfileType,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetAddress': ?targetAddress,
      'type': ?type,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptional(
        map['additionalConfiguration'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeNullableObject(
        map['authentication'],
        AuthenticationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      discoveredAssetEndpointProfileRef: pulumi.decodeOptional(
        map['discoveredAssetEndpointProfileRef'],
        pulumi.decodeString,
      ),
      endpointProfileType: pulumi.decodeOptional(
        map['endpointProfileType'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        AssetEndpointProfileStatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetAddress: pulumi.decodeOptional(
        map['targetAddress'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
