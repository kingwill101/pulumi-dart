// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDiscoveredAssetEndpointProfile.
class const GetDiscoveredAssetEndpointProfileResult({
  /// Stringified JSON that contains connectivity type specific further configuration (e.g. OPC UA, Modbus, ONVIF).
  final String? additionalConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Identifier used to detect changes in the asset endpoint profile.
  final String? discoveryId,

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

  /// List of supported authentication methods supported by the target server.
  final List<String>? supportedAuthenticationMethods,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The local valid URI specifying the network address/DNS name of a southbound device. The scheme part of the targetAddress URI specifies the type of the device. The additionalConfiguration field holds further connector type specific configuration.
  final String? targetAddress,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'azureApiVersion': ?azureApiVersion,
      'discoveryId': ?discoveryId,
      'endpointProfileType': ?endpointProfileType,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'supportedAuthenticationMethods': ?supportedAuthenticationMethods,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetAddress': ?targetAddress,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptional(
        map['additionalConfiguration'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      discoveryId: pulumi.decodeOptional(
        map['discoveryId'],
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
      supportedAuthenticationMethods: pulumi.decodeOptional(
        map['supportedAuthenticationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
