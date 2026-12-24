// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'messaging_endpoints.dart';

/// {@template pulumi_deviceregistry_namespace_device_args_doc}
/// The set of arguments for NamespaceDevice.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_namespace_device_args_doc}
class NamespaceDeviceArgs {
  /// A set of key-value pairs that contain custom attributes set by the customer.
  final pulumi.Input<dynamic>? attributes;

  /// The name of the device.
  final pulumi.Input<String?>? deviceName;

  /// Reference to a device. Populated only if the device had been created from discovery flow. Discovered device name must be provided.
  final pulumi.Input<String?>? discoveredDeviceRef;

  /// Indicates if the resource is enabled or not.
  final pulumi.Input<bool?>? enabled;

  /// Property bag containing the device's unassigned and assigned endpoints.
  final pulumi.Input<MessagingEndpoints?>? endpoints;

  /// The extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation;

  /// The Device ID provided by the customer.
  final pulumi.Input<String?>? externalDeviceId;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Device manufacturer.
  final pulumi.Input<String?>? manufacturer;

  /// Device model.
  final pulumi.Input<String?>? model;

  /// The name of the namespace.
  final pulumi.Input<String> namespaceName;

  /// Device operating system.
  final pulumi.Input<String?>? operatingSystem;

  /// Device operating system version.
  final pulumi.Input<String?>? operatingSystemVersion;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [NamespaceDeviceArgs].
  /// [attributes] A set of key-value pairs that contain custom attributes set by the customer.
  /// [deviceName] The name of the device.
  /// [discoveredDeviceRef] Reference to a device. Populated only if the device had been created from discovery flow. Discovered device name must be provided.
  /// [enabled] Indicates if the resource is enabled or not.
  /// [endpoints] Property bag containing the device's unassigned and assigned endpoints.
  /// [extendedLocation] The extended location.
  /// [externalDeviceId] The Device ID provided by the customer.
  /// [location] The geo-location where the resource lives
  /// [manufacturer] Device manufacturer.
  /// [model] Device model.
  /// [namespaceName] The name of the namespace.
  /// [operatingSystem] Device operating system.
  /// [operatingSystemVersion] Device operating system version.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    this.attributes,
    this.deviceName,
    this.discoveredDeviceRef,
    pulumi.Input<bool?>? enabled,
    this.endpoints,
    this.extendedLocation,
    this.externalDeviceId,
    this.location,
    this.manufacturer,
    this.model,
    required this.namespaceName,
    this.operatingSystem,
    this.operatingSystemVersion,
    required this.resourceGroupName,
    this.tags,
  }) : enabled = enabled ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'deviceName': ?deviceName,
      'discoveredDeviceRef': ?discoveredDeviceRef,
      'enabled': ?enabled,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            MessagingEndpoints,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'externalDeviceId': ?externalDeviceId,
      'location': ?location,
      'manufacturer': ?manufacturer,
      'model': ?model,
      'namespaceName': namespaceName,
      'operatingSystem': ?operatingSystem,
      'operatingSystemVersion': ?operatingSystemVersion,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => value,
      ),
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      discoveredDeviceRef: pulumi.decodeOptionalInput(
        map['discoveredDeviceRef'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpoints: pulumi.decodeOptionalObjectInput(
        map['endpoints'],
        MessagingEndpoints.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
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
    );
  }
}
