// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSyncMember.
class const GetSyncMemberResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Database name of the member database in the sync member.
  final String? databaseName,

  /// Database type of the sync member.
  final String? databaseType,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Private endpoint name of the sync member if use private link connection is enabled, for sync members in Azure.
  final String? privateEndpointName,

  /// Server name of the member database in the sync member
  final String? serverName,

  /// SQL Server database id of the sync member.
  final String? sqlServerDatabaseId,

  /// ARM resource id of the sync agent in the sync member.
  final String? syncAgentId,

  /// Sync direction of the sync member.
  final String? syncDirection,

  /// ARM resource id of the sync member logical database, for sync members in Azure.
  final String? syncMemberAzureDatabaseResourceId,

  /// Sync state of the sync member.
  final String? syncState,

  /// Resource type.
  final String? type,

  /// Whether to use private link connection.
  final bool? usePrivateLinkConnection,

  /// User name of the member database in the sync member.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databaseName': ?databaseName,
      'databaseType': ?databaseType,
      'id': ?id,
      'name': ?name,
      'privateEndpointName': ?privateEndpointName,
      'serverName': ?serverName,
      'sqlServerDatabaseId': ?sqlServerDatabaseId,
      'syncAgentId': ?syncAgentId,
      'syncDirection': ?syncDirection,
      'syncMemberAzureDatabaseResourceId': ?syncMemberAzureDatabaseResourceId,
      'syncState': ?syncState,
      'type': ?type,
      'usePrivateLinkConnection': ?usePrivateLinkConnection,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      databaseType: pulumi.decodeOptional(
        map['databaseType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointName: pulumi.decodeOptional(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      sqlServerDatabaseId: pulumi.decodeOptional(
        map['sqlServerDatabaseId'],
        pulumi.decodeString,
      ),
      syncAgentId: pulumi.decodeOptional(
        map['syncAgentId'],
        pulumi.decodeString,
      ),
      syncDirection: pulumi.decodeOptional(
        map['syncDirection'],
        pulumi.decodeString,
      ),
      syncMemberAzureDatabaseResourceId: pulumi.decodeOptional(
        map['syncMemberAzureDatabaseResourceId'],
        pulumi.decodeString,
      ),
      syncState: pulumi.decodeOptional(map['syncState'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usePrivateLinkConnection: pulumi.decodeOptional(
        map['usePrivateLinkConnection'],
        pulumi.decodeBool,
      ),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
