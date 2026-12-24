// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_hub_route_table_get_virtual_hub_route_table_args_doc}
/// Arguments for getVirtualHubRouteTable.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_hub_route_table_get_virtual_hub_route_table_args_doc}
class const GetVirtualHubRouteTableArgs({
  /// The name of the Virtual Hub Route Table.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the Virtual Hub Route Table exists.
  required final pulumi.Input<String> resourceGroupName,

  /// The name which should be used for Virtual Hub Route Table.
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
