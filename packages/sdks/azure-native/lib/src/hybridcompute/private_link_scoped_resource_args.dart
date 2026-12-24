// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcompute_private_link_scoped_resource_args_doc}
/// The set of arguments for PrivateLinkScopedResource.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_private_link_scoped_resource_args_doc}
class const PrivateLinkScopedResourceArgs({
  /// The resource id of the scoped Azure monitor resource.
  final pulumi.Input<String?>? linkedResourceId,

  /// The name of the scoped resource object.
  final pulumi.Input<String?>? name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure Arc PrivateLinkScope resource.
  required final pulumi.Input<String> scopeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedResourceId': ?linkedResourceId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'scopeName': scopeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedResourceId: pulumi.decodeOptionalInput(
        map['linkedResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeName: pulumi.decodeInput(map['scopeName'], pulumi.decodeString),
    );
  }
}
