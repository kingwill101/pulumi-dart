// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_active_slot_active_slot_args_doc}
/// The set of arguments for ActiveSlot.
/// {@endtemplate}
/// {@macro pulumi_appservice_active_slot_active_slot_args_doc}
class const ActiveSlotArgs({
  /// The name of the App Service within which the Slot exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServiceName,

  /// The name of the App Service Slot which should be promoted to the Production Slot within the App Service.
  required final pulumi.Input<String> appServiceSlotName,

  /// The name of the resource group in which the App Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': appServiceName,
      'appServiceSlotName': appServiceSlotName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      appServiceSlotName: pulumi.decodeInput(
        map['appServiceSlotName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
