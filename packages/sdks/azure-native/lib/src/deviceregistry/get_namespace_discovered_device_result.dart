// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_messaging_endpoints_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceDiscoveredDevice.
class const GetNamespaceDiscoveredDeviceResult({
  /// A set of key-value pairs that contain custom attributes.
  final dynamic attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Identifier used to detect changes in the discovered device.
  final String? discoveryId,

  /// Endpoints for discovered devices.
  final DiscoveredMessagingEndpointsResponse? endpoints,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// A device ID that represents the device in a system external to Azure. Unique within scope of an Azure tenant.
  final String? externalDeviceId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Device manufacturer.
  final String? manufacturer,

  /// Device model.
  final String? model,

  /// The name of the resource
  final String? name,

  /// Device operating system name.
  final String? operatingSystem,

  /// Device operating system version.
  final String? operatingSystemVersion,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'azureApiVersion': ?azureApiVersion,
      'discoveryId': ?discoveryId,
      'endpoints': ?endpoints?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'externalDeviceId': ?externalDeviceId,
      'id': ?id,
      'location': ?location,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'name': ?name,
      'operatingSystem': ?operatingSystem,
      'operatingSystemVersion': ?operatingSystemVersion,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptional(map['attributes'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      discoveryId: pulumi.decodeOptional(
        map['discoveryId'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeNullableObject(
        map['endpoints'],
        DiscoveredMessagingEndpointsResponse.fromMap,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      externalDeviceId: pulumi.decodeOptional(
        map['externalDeviceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      manufacturer: pulumi.decodeOptional(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatingSystem: pulumi.decodeOptional(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      operatingSystemVersion: pulumi.decodeOptional(
        map['operatingSystemVersion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
