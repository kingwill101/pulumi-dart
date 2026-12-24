// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_logical_network_args_doc}
/// Arguments for getLogicalNetwork.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_logical_network_args_doc}
class const GetLogicalNetworkArgs({
  /// Name of the logical network
  required final pulumi.Input<String> logicalNetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicalNetworkName': logicalNetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicalNetworkName: pulumi.decodeInput(
        map['logicalNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
