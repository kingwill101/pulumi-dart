// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'transparent_data_encryption.dart';

/// Fleet database properties.
class const FleetDatabaseProperties({
  /// Database collation.
  final pulumi.Input<String?>? collation,

  /// Create mode. Available options: Default - Create a database. Copy - Copy the source database (source database name must be specified) PointInTimeRestore - Create a database by restoring source database from a point in time (source database name and restore from time must be specified)
  final pulumi.Input<dynamic>? createMode,

  /// Identity property.
  final pulumi.Input<Identity?>? identity,

  /// Additional database properties to be applied as the underlying database resource tags.
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// Restore from time when CreateMode is PointInTimeRestore.
  final pulumi.Input<String?>? restoreFromTime,

  /// Source database name used when CreateMode is Copy or PointInTimeRestore.
  final pulumi.Input<String?>? sourceDatabaseName,

  /// Name of the tier this database belongs to.
  final pulumi.Input<String?>? tierName,

  /// Transparent Data Encryption properties
  final pulumi.Input<TransparentDataEncryption?>? transparentDataEncryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': ?collation,
      'createMode': ?createMode,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'resourceTags': ?resourceTags,
      'restoreFromTime': ?restoreFromTime,
      'sourceDatabaseName': ?sourceDatabaseName,
      'tierName': ?tierName,
      'transparentDataEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            TransparentDataEncryption,
            Map<String, dynamic>
          >(transparentDataEncryption, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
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
        TransparentDataEncryption.fromMap,
      ),
    );
  }
}
