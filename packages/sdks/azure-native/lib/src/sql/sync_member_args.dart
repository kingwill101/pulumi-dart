// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_sync_member_args_doc}
/// The set of arguments for SyncMember.
/// {@endtemplate}
/// {@macro pulumi_sql_sync_member_args_doc}
class const SyncMemberArgs({
  /// Database name of the member database in the sync member.
  required final pulumi.Input<String> databaseName,

  /// Database type of the sync member.
  final pulumi.Input<dynamic>? databaseType,

  /// Password of the member database in the sync member.
  final pulumi.Input<String?>? password,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Server name of the member database in the sync member
  required final pulumi.Input<String> serverName,

  /// SQL Server database id of the sync member.
  final pulumi.Input<String?>? sqlServerDatabaseId,

  /// ARM resource id of the sync agent in the sync member.
  final pulumi.Input<String?>? syncAgentId,

  /// Sync direction of the sync member.
  final pulumi.Input<dynamic>? syncDirection,

  /// The name of the sync group on which the sync member is hosted.
  required final pulumi.Input<String> syncGroupName,

  /// ARM resource id of the sync member logical database, for sync members in Azure.
  final pulumi.Input<String?>? syncMemberAzureDatabaseResourceId,

  /// The name of the sync member.
  final pulumi.Input<String?>? syncMemberName,

  /// Whether to use private link connection.
  final pulumi.Input<bool?>? usePrivateLinkConnection,

  /// User name of the member database in the sync member.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'databaseType': ?databaseType,
      'password': ?password,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sqlServerDatabaseId': ?sqlServerDatabaseId,
      'syncAgentId': ?syncAgentId,
      'syncDirection': ?syncDirection,
      'syncGroupName': syncGroupName,
      'syncMemberAzureDatabaseResourceId': ?syncMemberAzureDatabaseResourceId,
      'syncMemberName': ?syncMemberName,
      'usePrivateLinkConnection': ?usePrivateLinkConnection,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptionalInput(
        map['databaseType'],
        (value) => value,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sqlServerDatabaseId: pulumi.decodeOptionalInput(
        map['sqlServerDatabaseId'],
        pulumi.decodeString,
      ),
      syncAgentId: pulumi.decodeOptionalInput(
        map['syncAgentId'],
        pulumi.decodeString,
      ),
      syncDirection: pulumi.decodeOptionalInput(
        map['syncDirection'],
        (value) => value,
      ),
      syncGroupName: pulumi.decodeInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
      syncMemberAzureDatabaseResourceId: pulumi.decodeOptionalInput(
        map['syncMemberAzureDatabaseResourceId'],
        pulumi.decodeString,
      ),
      syncMemberName: pulumi.decodeOptionalInput(
        map['syncMemberName'],
        pulumi.decodeString,
      ),
      usePrivateLinkConnection: pulumi.decodeOptionalInput(
        map['usePrivateLinkConnection'],
        pulumi.decodeBool,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
