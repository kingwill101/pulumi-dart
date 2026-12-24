// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_network_connection_get_network_connection_args_doc}
/// Arguments for getNetworkConnection.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_network_connection_get_network_connection_args_doc}
class const GetNetworkConnectionArgs({
  /// The name of this Dev Center Network Connection.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Dev Center Network Connection exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
