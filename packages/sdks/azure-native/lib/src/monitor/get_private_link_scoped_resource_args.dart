// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_private_link_scoped_resource_args_doc}
/// Arguments for getPrivateLinkScopedResource.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_private_link_scoped_resource_args_doc}
class const GetPrivateLinkScopedResourceArgs({
  /// The name of the scoped resource object.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure Monitor PrivateLinkScope resource.
  required final pulumi.Input<String> scopeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'scopeName': scopeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeName: pulumi.decodeInput(map['scopeName'], pulumi.decodeString),
    );
  }
}
