// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshots_filter.dart';
import 'get_snapshots_snapshot.dart';

/// Result data returned by getSnapshots.
class const GetSnapshotsResult({
  /// Identifier of the DB instance from which the snapshot was taken.
  final String? dbInstanceIdentifier,

  /// Identifier of the DB snapshot.
  final String? dbSnapshotIdentifier,
  final List<GetSnapshotsFilter>? filters,
  final bool? includePublic,
  final bool? includeShared,
  final String? region,

  /// Type of the DB snapshot.
  final String? snapshotType,

  /// List of snapshots.
  final List<GetSnapshotsSnapshot>? snapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'dbSnapshotIdentifier': ?dbSnapshotIdentifier,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSnapshotsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'includePublic': ?includePublic,
      'includeShared': ?includeShared,
      'region': ?region,
      'snapshotType': ?snapshotType,
      'snapshots': ?switch (snapshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSnapshotsSnapshot, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbInstanceIdentifier: pulumi.decodeOptional(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      dbSnapshotIdentifier: pulumi.decodeOptional(
        map['dbSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotsFilter.fromMap),
      ),
      includePublic: pulumi.decodeOptional(
        map['includePublic'],
        pulumi.decodeBool,
      ),
      includeShared: pulumi.decodeOptional(
        map['includeShared'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      snapshotType: pulumi.decodeOptional(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      snapshots: pulumi.decodeOptional(
        map['snapshots'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotsSnapshot.fromMap),
      ),
    );
  }
}
