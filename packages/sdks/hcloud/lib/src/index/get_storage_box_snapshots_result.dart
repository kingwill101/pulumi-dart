// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_box_snapshots_snapshot.dart';

/// Result data returned by getStorageBoxSnapshots.
class const GetStorageBoxSnapshotsResult({
  final List<GetStorageBoxSnapshotsSnapshot>? snapshots,

  /// ID of the Storage Box.
  final int? storageBoxId,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshots': ?switch (snapshots) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStorageBoxSnapshotsSnapshot,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageBoxId': ?storageBoxId,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshots: pulumi.decodeOptional(
        map['snapshots'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStorageBoxSnapshotsSnapshot.fromMap,
        ),
      ),
      storageBoxId: pulumi.decodeOptional(
        map['storageBoxId'],
        pulumi.decodeInt,
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
