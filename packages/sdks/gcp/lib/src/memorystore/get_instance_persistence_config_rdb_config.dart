// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstancePersistenceConfigRdbConfig({
  /// Optional. Period between RDB snapshots.
  /// Possible values:
  /// ONE_HOUR
  /// SIX_HOURS
  /// TWELVE_HOURS
  /// TWENTY_FOUR_HOURS
  required final pulumi.Input<String> rdbSnapshotPeriod,

  /// Optional. Time that the first snapshot was/will be attempted, and to which future
  /// snapshots will be aligned. If not provided, the current time will be
  /// used.
  required final pulumi.Input<String> rdbSnapshotStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rdbSnapshotPeriod': rdbSnapshotPeriod,
      'rdbSnapshotStartTime': rdbSnapshotStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rdbSnapshotPeriod: pulumi.decodeInput(
        map['rdbSnapshotPeriod'],
        pulumi.decodeString,
      ),
      rdbSnapshotStartTime: pulumi.decodeInput(
        map['rdbSnapshotStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
