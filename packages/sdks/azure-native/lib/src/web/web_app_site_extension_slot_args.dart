// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_site_extension_slot_args_doc}
/// The set of arguments for WebAppSiteExtensionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_site_extension_slot_args_doc}
class const WebAppSiteExtensionSlotArgs({
  /// Site name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site extension name.
  final pulumi.Input<String?>? siteExtensionId,

  /// Name of the deployment slot. If a slot is not specified, the API uses the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'siteExtensionId': ?siteExtensionId,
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
      siteExtensionId: pulumi.decodeOptionalInput(
        map['siteExtensionId'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
