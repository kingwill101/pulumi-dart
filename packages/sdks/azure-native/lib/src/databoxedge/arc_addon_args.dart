// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_arc_addon_args_doc}
/// The set of arguments for ArcAddon.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_arc_addon_args_doc}
class const ArcAddonArgs({
  /// The addon name.
  final pulumi.Input<String?>? addonName,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Addon type.
  /// Expected value is 'ArcForKubernetes'.
  required final pulumi.Input<String> kind,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Arc resource location
  required final pulumi.Input<String> resourceLocation,

  /// Arc resource Name
  required final pulumi.Input<String> resourceName,

  /// The role name.
  required final pulumi.Input<String> roleName,

  /// Arc resource subscription Id
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'deviceName': deviceName,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'resourceLocation': resourceLocation,
      'resourceName': resourceName,
      'roleName': roleName,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptionalInput(
        map['addonName'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeInput(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
