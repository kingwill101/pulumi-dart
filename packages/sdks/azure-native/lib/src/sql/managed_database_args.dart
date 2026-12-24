// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_managed_database_args_doc}
/// The set of arguments for ManagedDatabase.
/// {@endtemplate}
/// {@macro pulumi_sql_managed_database_args_doc}
class const ManagedDatabaseArgs({
  /// Whether to auto complete restore of this managed database.
  final pulumi.Input<bool?>? autoCompleteRestore,

  /// Collation of the metadata catalog.
  final pulumi.Input<dynamic>? catalogCollation,

  /// Collation of the managed database.
  final pulumi.Input<String?>? collation,

  /// Managed database create mode. PointInTimeRestore: Create a database by restoring a point in time backup of an existing database. SourceDatabaseName, SourceManagedInstanceName and PointInTime must be specified. RestoreExternalBackup: Create a database by restoring from external backup files. Collation, StorageContainerUri and StorageContainerSasToken must be specified. Recovery: Creates a database by restoring a geo-replicated backup. RecoverableDatabaseId must be specified as the recoverable database resource ID to restore. RestoreLongTermRetentionBackup: Create a database by restoring from a long term retention backup (longTermRetentionBackupResourceId required).
  final pulumi.Input<dynamic>? createMode,

  /// The restorable cross-subscription dropped database resource id to restore when creating this database.
  final pulumi.Input<String?>? crossSubscriptionRestorableDroppedDatabaseId,

  /// The resource identifier of the cross-subscription source database associated with create operation of this database.
  final pulumi.Input<String?>? crossSubscriptionSourceDatabaseId,

  /// Target managed instance id used in cross-subscription restore.
  final pulumi.Input<String?>? crossSubscriptionTargetManagedInstanceId,

  /// The name of the database.
  final pulumi.Input<String?>? databaseName,

  /// Whether or not this database is a ledger database, which means all tables in the database are ledger tables. Note: the value of this property cannot be changed after the database has been created.
  final pulumi.Input<bool?>? isLedgerOn,

  /// Last backup file name for restore of this managed database.
  final pulumi.Input<String?>? lastBackupName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the Long Term Retention backup to be used for restore of this managed database.
  final pulumi.Input<String?>? longTermRetentionBackupResourceId,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The resource identifier of the recoverable database associated with create operation of this database.
  final pulumi.Input<String?>? recoverableDatabaseId,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The restorable dropped database resource id to restore when creating this database.
  final pulumi.Input<String?>? restorableDroppedDatabaseId,

  /// Conditional. If createMode is PointInTimeRestore, this value is required. Specifies the point in time (ISO8601 format) of the source database that will be restored to create the new database.
  final pulumi.Input<String?>? restorePointInTime,

  /// The resource identifier of the source database associated with create operation of this database.
  final pulumi.Input<String?>? sourceDatabaseId,

  /// Conditional. If createMode is RestoreExternalBackup, this value is used. Specifies the identity used for storage container authentication. Can be 'SharedAccessSignature' or 'ManagedIdentity'; if not specified 'SharedAccessSignature' is assumed.
  final pulumi.Input<String?>? storageContainerIdentity,

  /// Conditional. If createMode is RestoreExternalBackup and storageContainerIdentity is not ManagedIdentity, this value is required. Specifies the storage container sas token.
  final pulumi.Input<String?>? storageContainerSasToken,

  /// Conditional. If createMode is RestoreExternalBackup, this value is required. Specifies the uri of the storage container where backups for this restore are stored.
  final pulumi.Input<String?>? storageContainerUri,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCompleteRestore': ?autoCompleteRestore,
      'catalogCollation': ?catalogCollation,
      'collation': ?collation,
      'createMode': ?createMode,
      'crossSubscriptionRestorableDroppedDatabaseId':
          ?crossSubscriptionRestorableDroppedDatabaseId,
      'crossSubscriptionSourceDatabaseId': ?crossSubscriptionSourceDatabaseId,
      'crossSubscriptionTargetManagedInstanceId':
          ?crossSubscriptionTargetManagedInstanceId,
      'databaseName': ?databaseName,
      'isLedgerOn': ?isLedgerOn,
      'lastBackupName': ?lastBackupName,
      'location': ?location,
      'longTermRetentionBackupResourceId': ?longTermRetentionBackupResourceId,
      'managedInstanceName': managedInstanceName,
      'recoverableDatabaseId': ?recoverableDatabaseId,
      'resourceGroupName': resourceGroupName,
      'restorableDroppedDatabaseId': ?restorableDroppedDatabaseId,
      'restorePointInTime': ?restorePointInTime,
      'sourceDatabaseId': ?sourceDatabaseId,
      'storageContainerIdentity': ?storageContainerIdentity,
      'storageContainerSasToken': ?storageContainerSasToken,
      'storageContainerUri': ?storageContainerUri,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCompleteRestore: pulumi.decodeOptionalInput(
        map['autoCompleteRestore'],
        pulumi.decodeBool,
      ),
      catalogCollation: pulumi.decodeOptionalInput(
        map['catalogCollation'],
        (value) => value,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      crossSubscriptionRestorableDroppedDatabaseId: pulumi.decodeOptionalInput(
        map['crossSubscriptionRestorableDroppedDatabaseId'],
        pulumi.decodeString,
      ),
      crossSubscriptionSourceDatabaseId: pulumi.decodeOptionalInput(
        map['crossSubscriptionSourceDatabaseId'],
        pulumi.decodeString,
      ),
      crossSubscriptionTargetManagedInstanceId: pulumi.decodeOptionalInput(
        map['crossSubscriptionTargetManagedInstanceId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      isLedgerOn: pulumi.decodeOptionalInput(
        map['isLedgerOn'],
        pulumi.decodeBool,
      ),
      lastBackupName: pulumi.decodeOptionalInput(
        map['lastBackupName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      longTermRetentionBackupResourceId: pulumi.decodeOptionalInput(
        map['longTermRetentionBackupResourceId'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      recoverableDatabaseId: pulumi.decodeOptionalInput(
        map['recoverableDatabaseId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorableDroppedDatabaseId: pulumi.decodeOptionalInput(
        map['restorableDroppedDatabaseId'],
        pulumi.decodeString,
      ),
      restorePointInTime: pulumi.decodeOptionalInput(
        map['restorePointInTime'],
        pulumi.decodeString,
      ),
      sourceDatabaseId: pulumi.decodeOptionalInput(
        map['sourceDatabaseId'],
        pulumi.decodeString,
      ),
      storageContainerIdentity: pulumi.decodeOptionalInput(
        map['storageContainerIdentity'],
        pulumi.decodeString,
      ),
      storageContainerSasToken: pulumi.decodeOptionalInput(
        map['storageContainerSasToken'],
        pulumi.decodeString,
      ),
      storageContainerUri: pulumi.decodeOptionalInput(
        map['storageContainerUri'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
