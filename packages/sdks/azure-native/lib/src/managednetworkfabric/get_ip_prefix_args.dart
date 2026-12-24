// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_ip_prefix_args_doc}
/// Arguments for getIpPrefix.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_ip_prefix_args_doc}
class const GetIpPrefixArgs({
  /// Name of the IP Prefix.
  required final pulumi.Input<String> ipPrefixName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipPrefixName': ipPrefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipPrefixName: pulumi.decodeInput(
        map['ipPrefixName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
