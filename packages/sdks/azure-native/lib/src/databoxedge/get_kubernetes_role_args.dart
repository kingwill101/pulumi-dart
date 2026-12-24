// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_get_kubernetes_role_args_doc}
/// Arguments for getKubernetesRole.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_get_kubernetes_role_args_doc}
class const GetKubernetesRoleArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The role name.
  required final pulumi.Input<String> name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
