// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_sync_get_sync_args_doc}
/// Arguments for getSync.
/// {@endtemplate}
/// {@macro pulumi_storage_get_sync_get_sync_args_doc}
class const GetSyncArgs({
  /// The name of this Storage Sync.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Storage Sync exists.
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
