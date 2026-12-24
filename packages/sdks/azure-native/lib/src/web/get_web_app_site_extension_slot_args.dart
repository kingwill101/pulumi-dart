// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_site_extension_slot_args_doc}
/// Arguments for getWebAppSiteExtensionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_site_extension_slot_args_doc}
class const GetWebAppSiteExtensionSlotArgs({
  /// Site name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site extension name.
  required final pulumi.Input<String> siteExtensionId,

  /// Name of the deployment slot. If a slot is not specified, the API uses the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'siteExtensionId': siteExtensionId,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteExtensionId: pulumi.decodeInput(
        map['siteExtensionId'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
