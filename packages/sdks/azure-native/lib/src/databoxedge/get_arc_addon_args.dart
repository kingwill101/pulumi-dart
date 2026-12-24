// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_get_arc_addon_args_doc}
/// Arguments for getArcAddon.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_get_arc_addon_args_doc}
class const GetArcAddonArgs({
  /// The addon name.
  required final pulumi.Input<String> addonName,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': addonName,
      'deviceName': deviceName,
      'resourceGroupName': resourceGroupName,
      'roleName': roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeInput(map['addonName'], pulumi.decodeString),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
