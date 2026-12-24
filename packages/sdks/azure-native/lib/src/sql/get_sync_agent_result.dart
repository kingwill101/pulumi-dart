// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSyncAgent.
class const GetSyncAgentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Expiration time of the sync agent version.
  final String? expiryTime,

  /// Resource ID.
  final String? id,

  /// If the sync agent version is up to date.
  final bool? isUpToDate,

  /// Last alive time of the sync agent.
  final String? lastAliveTime,

  /// Resource name.
  final String? name,

  /// State of the sync agent.
  final String? state,

  /// ARM resource id of the sync database in the sync agent.
  final String? syncDatabaseId,

  /// Resource type.
  final String? type,

  /// Version of the sync agent.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'expiryTime': ?expiryTime,
      'id': ?id,
      'isUpToDate': ?isUpToDate,
      'lastAliveTime': ?lastAliveTime,
      'name': ?name,
      'state': ?state,
      'syncDatabaseId': ?syncDatabaseId,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      expiryTime: pulumi.decodeOptional(map['expiryTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isUpToDate: pulumi.decodeOptional(map['isUpToDate'], pulumi.decodeBool),
      lastAliveTime: pulumi.decodeOptional(
        map['lastAliveTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      syncDatabaseId: pulumi.decodeOptional(
        map['syncDatabaseId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
