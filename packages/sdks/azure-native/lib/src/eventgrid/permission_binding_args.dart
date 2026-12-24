// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_permission_binding_args_doc}
/// The set of arguments for PermissionBinding.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_permission_binding_args_doc}
class const PermissionBindingArgs({
  /// The name of the client group resource that the permission is bound to.
  /// The client group needs to be a resource under the same namespace the permission binding is a part of.
  final pulumi.Input<String?>? clientGroupName,

  /// Description for the Permission Binding resource.
  final pulumi.Input<String?>? description,

  /// Name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// The allowed permission.
  final pulumi.Input<dynamic>? permission,

  /// The permission binding name.
  final pulumi.Input<String?>? permissionBindingName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Topic Space resource that the permission is bound to.
  /// The Topic space needs to be a resource under the same namespace the permission binding is a part of.
  final pulumi.Input<String?>? topicSpaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientGroupName': ?clientGroupName,
      'description': ?description,
      'namespaceName': namespaceName,
      'permission': ?permission,
      'permissionBindingName': ?permissionBindingName,
      'resourceGroupName': resourceGroupName,
      'topicSpaceName': ?topicSpaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientGroupName: pulumi.decodeOptionalInput(
        map['clientGroupName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      permission: pulumi.decodeOptionalInput(
        map['permission'],
        (value) => value,
      ),
      permissionBindingName: pulumi.decodeOptionalInput(
        map['permissionBindingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topicSpaceName: pulumi.decodeOptionalInput(
        map['topicSpaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
