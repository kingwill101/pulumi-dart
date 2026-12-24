// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagesync_get_registered_server_args_doc}
/// Arguments for getRegisteredServer.
/// {@endtemplate}
/// {@macro pulumi_storagesync_get_registered_server_args_doc}
class const GetRegisteredServerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// GUID identifying the on-premises server.
  required final pulumi.Input<String> serverId,

  /// Name of Storage Sync Service resource.
  required final pulumi.Input<String> storageSyncServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverId': serverId,
      'storageSyncServiceName': storageSyncServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      storageSyncServiceName: pulumi.decodeInput(
        map['storageSyncServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
