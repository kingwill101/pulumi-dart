// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_response.dart';
import 'sync_group_schema_response.dart';

/// Result data returned by getSyncGroup.
class const GetSyncGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Conflict logging retention period.
  final int? conflictLoggingRetentionInDays,

  /// Conflict resolution policy of the sync group.
  final String? conflictResolutionPolicy,

  /// If conflict logging is enabled.
  final bool? enableConflictLogging,

  /// User name for the sync group hub database credential.
  final String? hubDatabaseUserName,

  /// Resource ID.
  final String? id,

  /// Sync interval of the sync group.
  final int? interval,

  /// Last sync time of the sync group.
  final String? lastSyncTime,

  /// Resource name.
  final String? name,

  /// Private endpoint name of the sync group if use private link connection is enabled.
  final String? privateEndpointName,

  /// Sync schema of the sync group.
  final SyncGroupSchemaResponse? schema,

  /// The name and capacity of the SKU.
  final SkuResponse? sku,

  /// ARM resource id of the sync database in the sync group.
  final String? syncDatabaseId,

  /// Sync state of the sync group.
  final String? syncState,

  /// Resource type.
  final String? type,

  /// If use private link connection is enabled.
  final bool? usePrivateLinkConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'conflictLoggingRetentionInDays': ?conflictLoggingRetentionInDays,
      'conflictResolutionPolicy': ?conflictResolutionPolicy,
      'enableConflictLogging': ?enableConflictLogging,
      'hubDatabaseUserName': ?hubDatabaseUserName,
      'id': ?id,
      'interval': ?interval,
      'lastSyncTime': ?lastSyncTime,
      'name': ?name,
      'privateEndpointName': ?privateEndpointName,
      'schema': ?schema?.toMap(),
      'sku': ?sku?.toMap(),
      'syncDatabaseId': ?syncDatabaseId,
      'syncState': ?syncState,
      'type': ?type,
      'usePrivateLinkConnection': ?usePrivateLinkConnection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conflictLoggingRetentionInDays: pulumi.decodeOptional(
        map['conflictLoggingRetentionInDays'],
        pulumi.decodeInt,
      ),
      conflictResolutionPolicy: pulumi.decodeOptional(
        map['conflictResolutionPolicy'],
        pulumi.decodeString,
      ),
      enableConflictLogging: pulumi.decodeOptional(
        map['enableConflictLogging'],
        pulumi.decodeBool,
      ),
      hubDatabaseUserName: pulumi.decodeOptional(
        map['hubDatabaseUserName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      lastSyncTime: pulumi.decodeOptional(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointName: pulumi.decodeOptional(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        SyncGroupSchemaResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      syncDatabaseId: pulumi.decodeOptional(
        map['syncDatabaseId'],
        pulumi.decodeString,
      ),
      syncState: pulumi.decodeOptional(map['syncState'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      usePrivateLinkConnection: pulumi.decodeOptional(
        map['usePrivateLinkConnection'],
        pulumi.decodeBool,
      ),
    );
  }
}
