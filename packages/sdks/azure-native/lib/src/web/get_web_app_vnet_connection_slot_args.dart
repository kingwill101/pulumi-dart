// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_vnet_connection_slot_args_doc}
/// Arguments for getWebAppVnetConnectionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_vnet_connection_slot_args_doc}
class const GetWebAppVnetConnectionSlotArgs({
  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the named virtual network for the production slot.
  required final pulumi.Input<String> slot,

  /// Name of the virtual network.
  required final pulumi.Input<String> vnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'vnetName': vnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      vnetName: pulumi.decodeInput(map['vnetName'], pulumi.decodeString),
    );
  }
}
