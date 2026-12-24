// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'transparent_data_encryption_response.dart';

/// Fleet database properties.
class const FleetDatabasePropertiesResponse({
  /// Backup retention in days.
  required final pulumi.Input<int> backupRetentionDays,

  /// Database collation.
  final pulumi.Input<String?>? collation,

  /// Connection string to connect to the database with.
  required final pulumi.Input<String> connectionString,

  /// Create mode. Available options: Default - Create a database. Copy - Copy the source database (source database name must be specified) PointInTimeRestore - Create a database by restoring source database from a point in time (source database name and restore from time must be specified)
  final pulumi.Input<String?>? createMode,

  /// Maximum database size in Gb.
  required final pulumi.Input<int> databaseSizeGbMax,

  /// Earliest restore time.
  required final pulumi.Input<String> earliestRestoreTime,

  /// Identity property.
  final pulumi.Input<IdentityResponse?>? identity,

  /// Latest restore time.
  required final pulumi.Input<String> latestRestoreTime,

  /// Resource identifier for the underlying database resource.
  required final pulumi.Input<String> originalDatabaseId,

  /// Database state.
  required final pulumi.Input<String> provisioningState,

  /// If true, database is recoverable.
  required final pulumi.Input<bool> recoverable,

  /// Additional database properties to be applied as the underlying database resource tags.
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// Restore from time when CreateMode is PointInTimeRestore.
  final pulumi.Input<String?>? restoreFromTime,

  /// Source database name used when CreateMode is Copy or PointInTimeRestore.
  final pulumi.Input<String?>? sourceDatabaseName,

  /// Name of the tier this database belongs to.
  final pulumi.Input<String?>? tierName,

  /// Transparent Data Encryption properties
  final pulumi.Input<TransparentDataEncryptionResponse?>?
  transparentDataEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionDays': backupRetentionDays,
      'collation': ?collation,
      'connectionString': connectionString,
      'createMode': ?createMode,
      'databaseSizeGbMax': databaseSizeGbMax,
      'earliestRestoreTime': earliestRestoreTime,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'latestRestoreTime': latestRestoreTime,
      'originalDatabaseId': originalDatabaseId,
      'provisioningState': provisioningState,
      'recoverable': recoverable,
      'resourceTags': ?resourceTags,
      'restoreFromTime': ?restoreFromTime,
      'sourceDatabaseName': ?sourceDatabaseName,
      'tierName': ?tierName,
      'transparentDataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            TransparentDataEncryptionResponse,
            Map<String, dynamic>
          >(transparentDataEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionDays: pulumi.decodeInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      databaseSizeGbMax: pulumi.decodeInput(
        map['databaseSizeGbMax'],
        pulumi.decodeInt,
      ),
      earliestRestoreTime: pulumi.decodeInput(
        map['earliestRestoreTime'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      latestRestoreTime: pulumi.decodeInput(
        map['latestRestoreTime'],
        pulumi.decodeString,
      ),
      originalDatabaseId: pulumi.decodeInput(
        map['originalDatabaseId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recoverable: pulumi.decodeInput(map['recoverable'], pulumi.decodeBool),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      restoreFromTime: pulumi.decodeOptionalInput(
        map['restoreFromTime'],
        pulumi.decodeString,
      ),
      sourceDatabaseName: pulumi.decodeOptionalInput(
        map['sourceDatabaseName'],
        pulumi.decodeString,
      ),
      tierName: pulumi.decodeOptionalInput(
        map['tierName'],
        pulumi.decodeString,
      ),
      transparentDataEncryption: pulumi.decodeOptionalObjectInput(
        map['transparentDataEncryption'],
        TransparentDataEncryptionResponse.fromMap,
      ),
    );
  }
}
