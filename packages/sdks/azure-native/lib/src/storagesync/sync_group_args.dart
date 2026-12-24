// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_sync_group_args_doc}
/// The set of arguments for SyncGroup.
/// {@endtemplate}
/// {@macro pulumi_storagesync_sync_group_args_doc}
class const SyncGroupArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,

  /// Name of Sync Group resource.
  final pulumi.Input<String?>? syncGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageSyncServiceName': storageSyncServiceName,
      'syncGroupName': ?syncGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
      syncGroupName: pulumi.decodeOptionalInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
