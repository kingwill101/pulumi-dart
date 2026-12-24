// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_l2_network_args_doc}
/// Arguments for getL2Network.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_l2_network_args_doc}
class const GetL2NetworkArgs({
  /// The name of the L2 network.
  required final pulumi.Input<String> l2NetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l2NetworkName': l2NetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l2NetworkName: pulumi.decodeInput(
        map['l2NetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
