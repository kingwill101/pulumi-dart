// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_rdbms_response.dart';

/// PostgreSQL data source configuration
class const PostgresqlSourceConfigResponse({
  /// PostgreSQL objects to exclude from the stream.
  required final pulumi.Input<PostgresqlRdbmsResponse> excludeObjects,

  /// PostgreSQL objects to include in the stream.
  required final pulumi.Input<PostgresqlRdbmsResponse> includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  required final pulumi.Input<int> maxConcurrentBackfillTasks,

  /// The name of the publication that includes the set of all tables that are defined in the stream's include_objects.
  required final pulumi.Input<String> publication,

  /// Immutable. The name of the logical replication slot that's configured with the pgoutput plugin.
  required final pulumi.Input<String> replicationSlot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          pulumi.Input.mapInputValue<
            PostgresqlRdbmsResponse,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          pulumi.Input.mapInputValue<
            PostgresqlRdbmsResponse,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': maxConcurrentBackfillTasks,
      'publication': publication,
      'replicationSlot': replicationSlot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeObjectInput(
        map['excludeObjects'],
        PostgresqlRdbmsResponse.fromMap,
      ),
      includeObjects: pulumi.decodeObjectInput(
        map['includeObjects'],
        PostgresqlRdbmsResponse.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeInput(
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
