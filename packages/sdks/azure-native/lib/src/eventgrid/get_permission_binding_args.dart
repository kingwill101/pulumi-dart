// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_permission_binding_args_doc}
/// Arguments for getPermissionBinding.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_permission_binding_args_doc}
class const GetPermissionBindingArgs({
  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// Name of the permission binding.
  required final pulumi.Input<String> permissionBindingName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'permissionBindingName': permissionBindingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      permissionBindingName: pulumi.decodeInput(
        map['permissionBindingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
