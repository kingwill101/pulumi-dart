// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';

/// {@template pulumi_managednetworkfabric_network_bootstrap_device_args_doc}
/// The set of arguments for NetworkBootstrapDevice.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_bootstrap_device_args_doc}
class const NetworkBootstrapDeviceArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// The host name of the device.
  final pulumi.Input<String?>? hostName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Network Bootstrap Device.
  final pulumi.Input<String?>? networkBootstrapDeviceName,

  /// Network Bootstrap Device SKU name.
  final pulumi.Input<String?>? networkDeviceSku,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Serial number of the device. Format of serial Number - Make;Model;HardwareRevisionId;SerialNumber.
  final pulumi.Input<String?>? serialNumber,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'hostName': ?hostName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'networkBootstrapDeviceName': ?networkBootstrapDeviceName,
      'networkDeviceSku': ?networkDeviceSku,
      'resourceGroupName': resourceGroupName,
      'serialNumber': ?serialNumber,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkBootstrapDeviceName: pulumi.decodeOptionalInput(
        map['networkBootstrapDeviceName'],
        pulumi.decodeString,
      ),
      networkDeviceSku: pulumi.decodeOptionalInput(
        map['networkDeviceSku'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
