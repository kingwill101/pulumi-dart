// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_postgresql_source_config_exclude_objects.dart';
import 'stream_source_config_postgresql_source_config_include_objects.dart';

class const StreamSourceConfigPostgresqlSourceConfig({
  /// PostgreSQL objects to exclude from the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigPostgresqlSourceConfigExcludeObjects?>?
  excludeObjects,

  /// PostgreSQL objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigPostgresqlSourceConfigIncludeObjects?>?
  includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non
  /// negative. If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// The name of the publication that includes the set of all tables
  /// that are defined in the stream's include_objects.
  required final pulumi.Input<String> publication,

  /// The name of the logical replication slot that's configured with
  /// the pgoutput plugin.
  required final pulumi.Input<String> replicationSlot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigPostgresqlSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigPostgresqlSourceConfigIncludeObjects,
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
        StreamSourceConfigPostgresqlSourceConfigExcludeObjects.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigPostgresqlSourceConfigIncludeObjects.fromMap,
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
