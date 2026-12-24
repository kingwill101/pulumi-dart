// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_virtual_appliance_connection_args_doc}
/// Arguments for getNetworkVirtualApplianceConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_virtual_appliance_connection_args_doc}
class const GetNetworkVirtualApplianceConnectionArgs({
  /// The name of the NVA connection.
  required final pulumi.Input<String> connectionName,

  /// The name of the Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      networkVirtualApplianceName: pulumi.decodeInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
