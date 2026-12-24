// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasewatcher_get_shared_private_link_resource_args_doc}
/// Arguments for getSharedPrivateLinkResource.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_get_shared_private_link_resource_args_doc}
class const GetSharedPrivateLinkResourceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Shared Private Link resource name.
  required final pulumi.Input<String> sharedPrivateLinkResourceName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sharedPrivateLinkResourceName': sharedPrivateLinkResourceName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sharedPrivateLinkResourceName: pulumi.decodeInput(
        map['sharedPrivateLinkResourceName'],
        pulumi.decodeString,
      ),
      watcherName: pulumi.decodeInput(map['watcherName'], pulumi.decodeString),
    );
  }
}
