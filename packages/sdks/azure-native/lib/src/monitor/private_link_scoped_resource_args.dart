// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_private_link_scoped_resource_args_doc}
/// The set of arguments for PrivateLinkScopedResource.
/// {@endtemplate}
/// {@macro pulumi_monitor_private_link_scoped_resource_args_doc}
class const PrivateLinkScopedResourceArgs({
  /// The kind of scoped Azure monitor resource.
  final pulumi.Input<dynamic>? kind,

  /// The resource id of the scoped Azure monitor resource.
  final pulumi.Input<String?>? linkedResourceId,

  /// The name of the scoped resource object.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure Monitor PrivateLinkScope resource.
  required final pulumi.Input<String> scopeName,

  /// The location of a scoped subscription. Only needs to be specified for metric dataplane subscriptions.
  final pulumi.Input<String?>? subscriptionLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'linkedResourceId': ?linkedResourceId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'scopeName': scopeName,
      'subscriptionLocation': ?subscriptionLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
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
      subscriptionLocation: pulumi.decodeOptionalInput(
        map['subscriptionLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
