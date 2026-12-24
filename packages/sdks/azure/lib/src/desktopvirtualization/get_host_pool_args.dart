// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_host_pool_get_host_pool_args_doc}
/// Arguments for getHostPool.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_host_pool_get_host_pool_args_doc}
class const GetHostPoolArgs({
  /// The name of the Virtual Desktop Host Pool to retrieve.
  required final pulumi.Input<String> name,

  /// The name of the resource group where the Virtual Desktop Host Pool exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
