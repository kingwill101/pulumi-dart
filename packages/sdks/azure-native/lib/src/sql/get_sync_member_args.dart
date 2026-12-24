// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_sync_member_args_doc}
/// Arguments for getSyncMember.
/// {@endtemplate}
/// {@macro pulumi_sql_get_sync_member_args_doc}
class const GetSyncMemberArgs({
  /// The name of the database on which the sync group is hosted.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the sync group on which the sync member is hosted.
  required final pulumi.Input<String> syncGroupName,

  /// The name of the sync member.
  required final pulumi.Input<String> syncMemberName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'syncGroupName': syncGroupName,
      'syncMemberName': syncMemberName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      syncGroupName: pulumi.decodeInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
      syncMemberName: pulumi.decodeInput(
        map['syncMemberName'],
        pulumi.decodeString,
      ),
    );
  }
}
