import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_postgresql_database_status_replica.dart';
import 'get_postgresql_database_status_volume.dart';

/// Result data returned by getPostgresqlDatabaseStatus.
class const GetPostgresqlDatabaseStatusResult({
  final int? connectionsCurrent,
  final int? connectionsMax,
  final String? databaseId,
  final String? effectiveSyncMode,
  final String? engine,
  final String? health,
  final String? projectId,
  final bool? ready,
  final List<GetPostgresqlDatabaseStatusReplica>? replicas,
  final int? syncAcknowledgements,
  final bool? syncDegraded,
  final String? syncMode,
  final int? syncStandbyCount,
  final bool? syncStateConfirmed,
  final int? uptime,
  final String? version,
  final List<GetPostgresqlDatabaseStatusVolume>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionsCurrent': ?connectionsCurrent,
      'connectionsMax': ?connectionsMax,
      'databaseId': ?databaseId,
      'effectiveSyncMode': ?effectiveSyncMode,
      'engine': ?engine,
      'health': ?health,
      'projectId': ?projectId,
      'ready': ?ready,
      'replicas': ?switch (replicas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlDatabaseStatusReplica,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'syncAcknowledgements': ?syncAcknowledgements,
      'syncDegraded': ?syncDegraded,
      'syncMode': ?syncMode,
      'syncStandbyCount': ?syncStandbyCount,
      'syncStateConfirmed': ?syncStateConfirmed,
      'uptime': ?uptime,
      'version': ?version,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlDatabaseStatusVolume,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionsCurrent: pulumi.decodeOptional(
        map['connectionsCurrent'],
        pulumi.decodeInt,
      ),
      connectionsMax: pulumi.decodeOptional(
        map['connectionsMax'],
        pulumi.decodeInt,
      ),
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      effectiveSyncMode: pulumi.decodeOptional(
        map['effectiveSyncMode'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      ready: pulumi.decodeOptional(map['ready'], pulumi.decodeBool),
      replicas: pulumi.decodeOptional(
        map['replicas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPostgresqlDatabaseStatusReplica.fromMap,
        ),
      ),
      syncAcknowledgements: pulumi.decodeOptional(
        map['syncAcknowledgements'],
        pulumi.decodeInt,
      ),
      syncDegraded: pulumi.decodeOptional(
        map['syncDegraded'],
        pulumi.decodeBool,
      ),
      syncMode: pulumi.decodeOptional(map['syncMode'], pulumi.decodeString),
      syncStandbyCount: pulumi.decodeOptional(
        map['syncStandbyCount'],
        pulumi.decodeInt,
      ),
      syncStateConfirmed: pulumi.decodeOptional(
        map['syncStateConfirmed'],
        pulumi.decodeBool,
      ),
      uptime: pulumi.decodeOptional(map['uptime'], pulumi.decodeInt),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPostgresqlDatabaseStatusVolume.fromMap,
        ),
      ),
    );
  }
}
