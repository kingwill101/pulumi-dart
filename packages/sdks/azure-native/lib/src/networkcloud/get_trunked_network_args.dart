// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_trunked_network_args_doc}
/// Arguments for getTrunkedNetwork.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_trunked_network_args_doc}
class const GetTrunkedNetworkArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the trunked network.
  required final pulumi.Input<String> trunkedNetworkName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'trunkedNetworkName': trunkedNetworkName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      trunkedNetworkName: pulumi.decodeInput(
        map['trunkedNetworkName'],
        pulumi.decodeString,
      ),
    );
  }
}
