// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_ip_allocation_args_doc}
/// Arguments for getIpAllocation.
/// {@endtemplate}
/// {@macro pulumi_network_get_ip_allocation_args_doc}
class const GetIpAllocationArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the IpAllocation.
  required final pulumi.Input<String> ipAllocationName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'ipAllocationName': ipAllocationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      ipAllocationName: pulumi.decodeInput(
        map['ipAllocationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
