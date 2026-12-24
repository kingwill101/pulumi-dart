// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_cidr_properties.dart';

/// {@template pulumi_network_static_cidr_args_doc}
/// The set of arguments for StaticCidr.
/// {@endtemplate}
/// {@macro pulumi_network_static_cidr_args_doc}
class const StaticCidrArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// IP Address Manager Pool resource name.
  required final pulumi.Input<String> poolName,

  /// Properties of static CIDR resource.
  final pulumi.Input<StaticCidrProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Static Cidr allocation name.
  final pulumi.Input<String?>? staticCidrName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'poolName': poolName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            StaticCidrProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'staticCidrName': ?staticCidrName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        StaticCidrProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      staticCidrName: pulumi.decodeOptionalInput(
        map['staticCidrName'],
        pulumi.decodeString,
      ),
    );
  }
}
