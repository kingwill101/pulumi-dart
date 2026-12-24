// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_network_connection_args_doc}
/// Arguments for getNetworkConnection.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_network_connection_args_doc}
class const GetNetworkConnectionArgs({
  /// Name of the Network Connection that can be applied to a Pool.
  required final pulumi.Input<String> networkConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkConnectionName': networkConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkConnectionName: pulumi.decodeInput(
        map['networkConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
