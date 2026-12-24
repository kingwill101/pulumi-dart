// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_rdbms.dart';

/// PostgreSQL data source configuration
class const PostgresqlSourceConfig({
  /// PostgreSQL objects to exclude from the stream.
  final pulumi.Input<PostgresqlRdbms?>? excludeObjects,

  /// PostgreSQL objects to include in the stream.
  final pulumi.Input<PostgresqlRdbms?>? includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// The name of the publication that includes the set of all tables that are defined in the stream's include_objects.
  required final pulumi.Input<String> publication,

  /// Immutable. The name of the logical replication slot that's configured with the pgoutput plugin.
  required final pulumi.Input<String> replicationSlot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlRdbms,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            PostgresqlRdbms,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'publication': publication,
      'replicationSlot': replicationSlot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        PostgresqlRdbms.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        PostgresqlRdbms.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      publication: pulumi.decodeInput(map['publication'], pulumi.decodeString),
      replicationSlot: pulumi.decodeInput(
        map['replicationSlot'],
        pulumi.decodeString,
      ),
    );
  }
}
