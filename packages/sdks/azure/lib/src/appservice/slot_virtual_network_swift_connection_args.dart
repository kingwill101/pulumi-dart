// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_slot_virtual_network_swift_connection_slot_virtual_network_swift_connection_args_doc}
/// The set of arguments for SlotVirtualNetworkSwiftConnection.
/// {@endtemplate}
/// {@macro pulumi_appservice_slot_virtual_network_swift_connection_slot_virtual_network_swift_connection_args_doc}
class const SlotVirtualNetworkSwiftConnectionArgs({
  /// The ID of the App Service or Function App to associate to the VNet. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServiceId,

  /// The name of the App Service Slot or Function App Slot. Changing this forces a new resource to be created.
  required final pulumi.Input<String> slotName,

  /// The ID of the subnet the app service will be associated to (the subnet must have a `serviceDelegation` configured for `Microsoft.Web/serverFarms`).
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceId': appServiceId,
      'slotName': slotName,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceId: pulumi.decodeInput(
        map['appServiceId'],
        pulumi.decodeString,
      ),
      slotName: pulumi.decodeInput(map['slotName'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
