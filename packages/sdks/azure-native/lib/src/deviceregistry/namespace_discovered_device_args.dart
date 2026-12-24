// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_messaging_endpoints.dart';
import 'extended_location.dart';

/// {@template pulumi_deviceregistry_namespace_discovered_device_args_doc}
/// The set of arguments for NamespaceDiscoveredDevice.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_namespace_discovered_device_args_doc}
class const NamespaceDiscoveredDeviceArgs({
  /// A set of key-value pairs that contain custom attributes.
  final pulumi.Input<dynamic>? attributes,

  /// The name of the discovered device.
  final pulumi.Input<String?>? discoveredDeviceName,

  /// Identifier used to detect changes in the discovered device.
  required final pulumi.Input<String> discoveryId,

  /// Endpoints for discovered devices.
  final pulumi.Input<DiscoveredMessagingEndpoints?>? endpoints,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// A device ID that represents the device in a system external to Azure. Unique within scope of an Azure tenant.
  final pulumi.Input<String?>? externalDeviceId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Device manufacturer.
  final pulumi.Input<String?>? manufacturer,

  /// Device model.
  final pulumi.Input<String?>? model,

  /// The name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// Device operating system name.
  final pulumi.Input<String?>? operatingSystem,

  /// Device operating system version.
  final pulumi.Input<String?>? operatingSystemVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// An integer that is incremented each time the resource is modified.
  required final pulumi.Input<double> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'discoveredDeviceName': ?discoveredDeviceName,
      'discoveryId': discoveryId,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredMessagingEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'externalDeviceId': ?externalDeviceId,
      'location': ?location,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'namespaceName': namespaceName,
      'operatingSystem': ?operatingSystem,
      'operatingSystemVersion': ?operatingSystemVersion,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => value,
      ),
      discoveredDeviceName: pulumi.decodeOptionalInput(
        map['discoveredDeviceName'],
        pulumi.decodeString,
      ),
      discoveryId: pulumi.decodeInput(map['discoveryId'], pulumi.decodeString),
      endpoints: pulumi.decodeOptionalObjectInput(
        map['endpoints'],
        DiscoveredMessagingEndpoints.fromMap,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      externalDeviceId: pulumi.decodeOptionalInput(
        map['externalDeviceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manufacturer: pulumi.decodeOptionalInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      operatingSystem: pulumi.decodeOptionalInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      operatingSystemVersion: pulumi.decodeOptionalInput(
        map['operatingSystemVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeNumber),
    );
  }
}
