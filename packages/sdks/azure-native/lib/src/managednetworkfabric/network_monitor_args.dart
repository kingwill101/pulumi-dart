// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bmp_configuration_properties.dart';

/// {@template pulumi_managednetworkfabric_network_monitor_args_doc}
/// The set of arguments for NetworkMonitor.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_monitor_args_doc}
class const NetworkMonitorArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// BMP Configurations for the Network Fabric.
  final pulumi.Input<BmpConfigurationProperties?>? bmpConfiguration,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Network Monitor.
  final pulumi.Input<String?>? networkMonitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'bmpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BmpConfigurationProperties,
            Map<String, dynamic>
          >(bmpConfiguration, (value) => value.toMap()),
      'location': ?location,
      'networkMonitorName': ?networkMonitorName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      bmpConfiguration: pulumi.decodeOptionalObjectInput(
        map['bmpConfiguration'],
        BmpConfigurationProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkMonitorName: pulumi.decodeOptionalInput(
        map['networkMonitorName'],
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
