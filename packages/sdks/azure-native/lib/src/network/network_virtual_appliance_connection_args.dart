// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_virtual_appliance_connection_properties.dart';

/// {@template pulumi_network_network_virtual_appliance_connection_args_doc}
/// The set of arguments for NetworkVirtualApplianceConnection.
/// {@endtemplate}
/// {@macro pulumi_network_network_virtual_appliance_connection_args_doc}
class const NetworkVirtualApplianceConnectionArgs({
  /// The name of the NVA connection.
  final pulumi.Input<String?>? connectionName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource.
  final pulumi.Input<String?>? name,

  /// The name of the Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// Properties of the express route connection.
  final pulumi.Input<NetworkVirtualApplianceConnectionProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'id': ?id,
      'name': ?name,
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualApplianceConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkVirtualApplianceName: pulumi.decodeInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NetworkVirtualApplianceConnectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
