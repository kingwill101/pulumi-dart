// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_hub_connection_get_virtual_hub_connection_args_doc}
/// Arguments for getVirtualHubConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_hub_connection_get_virtual_hub_connection_args_doc}
class const GetVirtualHubConnectionArgs({
  /// The name of the Connection which should be retrieved.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the Virtual Hub Connection exists.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Hub where this Connection exists.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
