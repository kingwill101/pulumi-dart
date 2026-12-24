// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_dump_database_type_metastore_v1beta.dart';
import 'database_dump_type_metastore_v1beta.dart';

/// A specification of the location of and metadata about a database dump from a relational database management system.
class const DatabaseDumpMetastoreV1beta({
  /// The type of the database.
  final pulumi.Input<DatabaseDumpDatabaseTypeMetastoreV1beta?>? databaseType,

  /// A Cloud Storage object or folder URI that specifies the source from which to import metadata. It must begin with gs://.
  final pulumi.Input<String?>? gcsUri,

  /// The name of the source database.
  final pulumi.Input<String?>? sourceDatabase,

  /// Optional. The type of the database dump. If unspecified, defaults to MYSQL.
  final pulumi.Input<DatabaseDumpTypeMetastoreV1beta?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseType':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseDumpDatabaseTypeMetastoreV1beta,
            String
          >(databaseType, (value) => value.wireValue),
      'gcsUri': ?gcsUri,
      'sourceDatabase': ?sourceDatabase,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseDumpTypeMetastoreV1beta,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseType: pulumi.decodeEnumOptionalInput(
        map['databaseType'],
        DatabaseDumpDatabaseTypeMetastoreV1beta.fromValue,
      ),
      gcsUri: pulumi.decodeOptionalInput(map['gcsUri'], pulumi.decodeString),
      sourceDatabase: pulumi.decodeOptionalInput(
        map['sourceDatabase'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        DatabaseDumpTypeMetastoreV1beta.fromValue,
      ),
    );
  }
}
