// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_virtual_appliance_args_doc}
/// Arguments for getNetworkVirtualAppliance.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_virtual_appliance_args_doc}
class const GetNetworkVirtualApplianceArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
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
