// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_sync_group_get_sync_group_args_doc}
/// Arguments for getSyncGroup.
/// {@endtemplate}
/// {@macro pulumi_storage_get_sync_group_get_sync_group_args_doc}
class const GetSyncGroupArgs({
  /// The name of this Storage Sync Group.
  required final pulumi.Input<String> name,

  /// The resource ID of the Storage Sync where this Storage Sync Group is.
  required final pulumi.Input<String> storageSyncId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'storageSyncId': storageSyncId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageSyncId: pulumi.decodeInput(
        map['storageSyncId'],
        pulumi.decodeString,
      ),
    );
  }
}
