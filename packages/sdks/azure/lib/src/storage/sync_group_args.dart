// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_sync_group_sync_group_args_doc}
/// The set of arguments for SyncGroup.
/// {@endtemplate}
/// {@macro pulumi_storage_sync_group_sync_group_args_doc}
class const SyncGroupArgs({
  /// The name which should be used for this Storage Sync Group. Changing this forces a new Storage Sync Group to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Storage Sync where this Storage Sync Group is. Changing this forces a new Storage Sync Group to be created.
  required final pulumi.Input<String> storageSyncId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'storageSyncId': storageSyncId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageSyncId: pulumi.decodeInput(
        map['storageSyncId'],
        pulumi.decodeString,
      ),
    );
  }
}
