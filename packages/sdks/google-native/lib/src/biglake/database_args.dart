// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_type.dart';
import 'hive_database_options.dart';

/// {@template pulumi_biglake_v1_database_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_biglake_v1_database_args_doc}
class const DatabaseArgs({
  required final pulumi.Input<String> catalogId,

  /// Required. The ID to use for the database, which will become the final component of the database's resource name.
  required final pulumi.Input<String> databaseId,

  /// Options of a Hive database.
  final pulumi.Input<HiveDatabaseOptions?>? hiveOptions,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The database type.
  final pulumi.Input<DatabaseType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'databaseId': databaseId,
      'hiveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HiveDatabaseOptions,
            Map<String, dynamic>
          >(hiveOptions, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'type': ?pulumi.Input.mapOptionalInputValue<DatabaseType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      hiveOptions: pulumi.decodeOptionalObjectInput(
        map['hiveOptions'],
        HiveDatabaseOptions.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(map['type'], DatabaseType.fromValue),
    );
  }
}
