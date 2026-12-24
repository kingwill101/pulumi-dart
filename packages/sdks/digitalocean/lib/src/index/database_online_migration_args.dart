// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_online_migration_source.dart';

/// {@template pulumi_index_database_online_migration_database_online_migration_args_doc}
/// The set of arguments for DatabaseOnlineMigration.
/// {@endtemplate}
/// {@macro pulumi_index_database_online_migration_database_online_migration_args_doc}
class const DatabaseOnlineMigrationArgs({
  /// The ID of the target MySQL cluster.
  required final pulumi.Input<String> clusterId,

  /// When set to true, enables SSL encryption when connecting to the source database.
  final pulumi.Input<bool?>? disableSsl,

  /// A list of databases that should be ignored during migration.
  final pulumi.Input<List<String>?>? ignoreDbs,

  /// Configuration for migration
  required final pulumi.Input<DatabaseOnlineMigrationSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'disableSsl': ?disableSsl,
      'ignoreDbs': ?ignoreDbs,
      'source':
          pulumi.Input.mapInputValue<
            DatabaseOnlineMigrationSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      disableSsl: pulumi.decodeOptionalInput(
        map['disableSsl'],
        pulumi.decodeBool,
      ),
      ignoreDbs: pulumi.decodeOptionalInput(
        map['ignoreDbs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        DatabaseOnlineMigrationSource.fromMap,
      ),
    );
  }
}
