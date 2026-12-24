// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_application_settings_slot_args_doc}
/// The set of arguments for WebAppApplicationSettingsSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_application_settings_slot_args_doc}
class const WebAppApplicationSettingsSlotArgs({
  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Settings.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. By default, this API returns the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'name': name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
