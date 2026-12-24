// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_status_response.dart';
import 'extended_location_response.dart';
import 'messaging_endpoints_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceDevice.
class GetNamespaceDeviceResult {
  /// A set of key-value pairs that contain custom attributes set by the customer.
  final dynamic attributes;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Reference to a device. Populated only if the device had been created from discovery flow. Discovered device name must be provided.
  final String? discoveredDeviceRef;

  /// Indicates if the resource is enabled or not.
  final bool? enabled;

  /// Property bag containing the device's unassigned and assigned endpoints.
  final MessagingEndpointsResponse? endpoints;

  /// Resource Tag.
  final String? etag;

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation;

  /// The Device ID provided by the customer.
  final String? externalDeviceId;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// A timestamp (in UTC) that is updated each time the resource is modified.
  final String? lastTransitionTime;

  /// The geo-location where the resource lives
  final String? location;

  /// Device manufacturer.
  final String? manufacturer;

  /// Device model.
  final String? model;

  /// The name of the resource
  final String? name;

  /// Device operating system.
  final String? operatingSystem;

  /// Device operating system version.
  final String? operatingSystemVersion;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Device status updates.
  final DeviceStatusResponse? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// A unique identifier for the device.
  final String? uuid;

  /// An integer that is incremented each time the resource is modified.
  final double? version;

  /// Creates a new [GetNamespaceDeviceResult].
  /// [attributes] A set of key-value pairs that contain custom attributes set by the customer.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [discoveredDeviceRef] Reference to a device. Populated only if the device had been created from discovery flow. Discovered device name must be provided.
  /// [enabled] Indicates if the resource is enabled or not.
  /// [endpoints] Property bag containing the device's unassigned and assigned endpoints.
  /// [etag] Resource Tag.
  /// [extendedLocation] The extended location.
  /// [externalDeviceId] The Device ID provided by the customer.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [lastTransitionTime] A timestamp (in UTC) that is updated each time the resource is modified.
  /// [location] The geo-location where the resource lives
  /// [manufacturer] Device manufacturer.
  /// [model] Device model.
  /// [name] The name of the resource
  /// [operatingSystem] Device operating system.
  /// [operatingSystemVersion] Device operating system version.
  /// [provisioningState] Provisioning state of the resource.
  /// [status] Device status updates.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [uuid] A unique identifier for the device.
  /// [version] An integer that is incremented each time the resource is modified.
  new({
    this.attributes,
    this.azureApiVersion,
    this.discoveredDeviceRef,
    bool? enabled,
    this.endpoints,
    this.etag,
    this.extendedLocation,
    this.externalDeviceId,
    this.id,
    this.lastTransitionTime,
    this.location,
    this.manufacturer,
    this.model,
    this.name,
    this.operatingSystem,
    this.operatingSystemVersion,
    this.provisioningState,
    this.status,
    this.systemData,
    this.tags,
    this.type,
    this.uuid,
    this.version,
  }) : enabled = enabled ?? true;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'azureApiVersion': ?azureApiVersion,
      'discoveredDeviceRef': ?discoveredDeviceRef,
      'enabled': ?enabled,
      'endpoints': ?endpoints?.toMap(),
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'externalDeviceId': ?externalDeviceId,
      'id': ?id,
      'lastTransitionTime': ?lastTransitionTime,
      'location': ?location,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'name': ?name,
      'operatingSystem': ?operatingSystem,
      'operatingSystemVersion': ?operatingSystemVersion,
      'provisioningState': ?provisioningState,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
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
      discoveredDeviceRef: pulumi.decodeOptional(
        map['discoveredDeviceRef'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      endpoints: pulumi.decodeNullableObject(
        map['endpoints'],
        MessagingEndpointsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      externalDeviceId: pulumi.decodeOptional(
        map['externalDeviceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastTransitionTime: pulumi.decodeOptional(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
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
      status: pulumi.decodeNullableObject(
        map['status'],
        DeviceStatusResponse.fromMap,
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
