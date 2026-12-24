// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties.dart';
import 'monitor_properties.dart';
import 'resource_sku.dart';

/// {@template pulumi_elastic_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_elastic_monitor_args_doc}
class const MonitorArgs({
  /// Identity properties of the monitor resource.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The location of the monitor resource
  final pulumi.Input<String?>? location,

  /// Monitor resource name
  final pulumi.Input<String?>? monitorName,

  /// Properties of the monitor resource.
  final pulumi.Input<MonitorProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU of the monitor resource.
  final pulumi.Input<ResourceSku?>? sku,

  /// The tags of the monitor resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'monitorName': ?monitorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeOptionalInput(
        map['monitorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MonitorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ResourceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
