// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_l3_network_args_doc}
/// Arguments for getL3Network.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_l3_network_args_doc}
class const GetL3NetworkArgs({
  /// The name of the L3 network.
  required final pulumi.Input<String> l3NetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l3NetworkName': l3NetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l3NetworkName: pulumi.decodeInput(
        map['l3NetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
