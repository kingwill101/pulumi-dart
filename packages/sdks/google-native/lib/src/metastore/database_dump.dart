// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_dump_database_type.dart';
import 'database_dump_type.dart';

/// A specification of the location of and metadata about a database dump from a relational database management system.
class const DatabaseDump({
  /// The type of the database.
  final pulumi.Input<DatabaseDumpDatabaseType?>? databaseType,

  /// A Cloud Storage object or folder URI that specifies the source from which to import metadata. It must begin with gs://.
  final pulumi.Input<String?>? gcsUri,

  /// The name of the source database.
  final pulumi.Input<String?>? sourceDatabase,

  /// Optional. The type of the database dump. If unspecified, defaults to MYSQL.
  final pulumi.Input<DatabaseDumpType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType':
          ?pulumi.Input.mapOptionalInputValue<DatabaseDumpDatabaseType, String>(
            databaseType,
            (value) => value.wireValue,
          ),
      'gcsUri': ?gcsUri,
      'sourceDatabase': ?sourceDatabase,
      'type': ?pulumi.Input.mapOptionalInputValue<DatabaseDumpType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseType: pulumi.decodeEnumOptionalInput(
        map['databaseType'],
        DatabaseDumpDatabaseType.fromValue,
      ),
      gcsUri: pulumi.decodeOptionalInput(map['gcsUri'], pulumi.decodeString),
      sourceDatabase: pulumi.decodeOptionalInput(
        map['sourceDatabase'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        DatabaseDumpType.fromValue,
      ),
    );
  }
}
