// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_online_migration_source.dart';

/// Input properties used for looking up and filtering DatabaseOnlineMigration resources.
class const DatabaseOnlineMigrationState({
  /// The ID of the target MySQL cluster.
  final pulumi.Input<String?>? clusterId,

  /// The date and time when the online migration was created
  final pulumi.Input<String?>? createdAt,

  /// When set to true, enables SSL encryption when connecting to the source database.
  final pulumi.Input<bool?>? disableSsl,

  /// A list of databases that should be ignored during migration.
  final pulumi.Input<List<String>?>? ignoreDbs,

  /// Configuration for migration
  final pulumi.Input<DatabaseOnlineMigrationSource?>? source,

  /// The status of the online migration
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'createdAt': ?createdAt,
      'disableSsl': ?disableSsl,
      'ignoreDbs': ?ignoreDbs,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseOnlineMigrationSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      disableSsl: pulumi.decodeOptionalInput(
        map['disableSsl'],
        pulumi.decodeBool,
      ),
      ignoreDbs: pulumi.decodeOptionalInput(
        map['ignoreDbs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DatabaseOnlineMigrationSource.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
