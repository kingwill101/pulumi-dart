// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_hub_get_virtual_hub_args_doc}
/// Arguments for getVirtualHub.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_hub_get_virtual_hub_args_doc}
class const GetVirtualHubArgs({
  /// The name of the Virtual Hub.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the Virtual Hub exists.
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
