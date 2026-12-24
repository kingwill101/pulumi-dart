// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';
import 'sync_group_schema.dart';

/// {@template pulumi_sql_sync_group_args_doc}
/// The set of arguments for SyncGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_sync_group_args_doc}
class const SyncGroupArgs({
  /// Conflict logging retention period.
  final pulumi.Input<int?>? conflictLoggingRetentionInDays,

  /// Conflict resolution policy of the sync group.
  final pulumi.Input<dynamic>? conflictResolutionPolicy,

  /// The name of the database on which the sync group is hosted.
  required final pulumi.Input<String> databaseName,

  /// If conflict logging is enabled.
  final pulumi.Input<bool?>? enableConflictLogging,

  /// Password for the sync group hub database credential.
  final pulumi.Input<String?>? hubDatabasePassword,

  /// User name for the sync group hub database credential.
  final pulumi.Input<String?>? hubDatabaseUserName,

  /// Sync interval of the sync group.
  final pulumi.Input<int?>? interval,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Sync schema of the sync group.
  final pulumi.Input<SyncGroupSchema?>? schema,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name and capacity of the SKU.
  final pulumi.Input<Sku?>? sku,

  /// ARM resource id of the sync database in the sync group.
  final pulumi.Input<String?>? syncDatabaseId,

  /// The name of the sync group.
  final pulumi.Input<String?>? syncGroupName,

  /// If use private link connection is enabled.
  final pulumi.Input<bool?>? usePrivateLinkConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictLoggingRetentionInDays': ?conflictLoggingRetentionInDays,
      'conflictResolutionPolicy': ?conflictResolutionPolicy,
      'databaseName': databaseName,
      'enableConflictLogging': ?enableConflictLogging,
      'hubDatabasePassword': ?hubDatabasePassword,
      'hubDatabaseUserName': ?hubDatabaseUserName,
      'interval': ?interval,
      'resourceGroupName': resourceGroupName,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            SyncGroupSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'serverName': serverName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'syncDatabaseId': ?syncDatabaseId,
      'syncGroupName': ?syncGroupName,
      'usePrivateLinkConnection': ?usePrivateLinkConnection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictLoggingRetentionInDays: pulumi.decodeOptionalInput(
        map['conflictLoggingRetentionInDays'],
        pulumi.decodeInt,
      ),
      conflictResolutionPolicy: pulumi.decodeOptionalInput(
        map['conflictResolutionPolicy'],
        (value) => value,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      enableConflictLogging: pulumi.decodeOptionalInput(
        map['enableConflictLogging'],
        pulumi.decodeBool,
      ),
      hubDatabasePassword: pulumi.decodeOptionalInput(
        map['hubDatabasePassword'],
        pulumi.decodeString,
      ),
      hubDatabaseUserName: pulumi.decodeOptionalInput(
        map['hubDatabaseUserName'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        SyncGroupSchema.fromMap,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      syncDatabaseId: pulumi.decodeOptionalInput(
        map['syncDatabaseId'],
        pulumi.decodeString,
      ),
      syncGroupName: pulumi.decodeOptionalInput(
        map['syncGroupName'],
        pulumi.decodeString,
      ),
      usePrivateLinkConnection: pulumi.decodeOptionalInput(
        map['usePrivateLinkConnection'],
        pulumi.decodeBool,
      ),
    );
  }
}
