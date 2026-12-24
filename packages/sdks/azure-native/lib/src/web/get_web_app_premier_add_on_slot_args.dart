// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_premier_add_on_slot_args_doc}
/// Arguments for getWebAppPremierAddOnSlot.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_premier_add_on_slot_args_doc}
class const GetWebAppPremierAddOnSlotArgs({
  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Add-on name.
  required final pulumi.Input<String> premierAddOnName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the named add-on for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'premierAddOnName': premierAddOnName,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      premierAddOnName: pulumi.decodeInput(
        map['premierAddOnName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
