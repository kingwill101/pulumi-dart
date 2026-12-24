// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_snapshot_schedule.dart';

/// Result data returned by getShare.
class const GetShareResult({
  final String? accountId,

  /// The description of the Data Share.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The kind of the Data Share.
  final String? kind,

  /// The name of the snapshot schedule.
  final String? name,

  /// A `snapshotSchedule` block as defined below.
  final List<GetShareSnapshotSchedule>? snapshotSchedules,

  /// The terms of the Data Share.
  final String? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'snapshotSchedules': ?switch (snapshotSchedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetShareSnapshotSchedule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'terms': ?terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      snapshotSchedules: pulumi.decodeOptional(
        map['snapshotSchedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetShareSnapshotSchedule.fromMap),
      ),
      terms: pulumi.decodeOptional(map['terms'], pulumi.decodeString),
    );
  }
}
