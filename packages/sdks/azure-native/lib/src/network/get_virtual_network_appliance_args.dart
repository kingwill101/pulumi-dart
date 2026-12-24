// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_appliance_args_doc}
/// Arguments for getVirtualNetworkAppliance.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_appliance_args_doc}
class const GetVirtualNetworkApplianceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network appliance.
  required final pulumi.Input<String> virtualNetworkApplianceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualNetworkApplianceName': virtualNetworkApplianceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkApplianceName: pulumi.decodeInput(
        map['virtualNetworkApplianceName'],
        pulumi.decodeString,
      ),
    );
  }
}
