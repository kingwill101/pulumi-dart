// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of the persistence functionality.
class const PersistenceConfigResponseRedisV1beta1({
  /// Optional. Controls whether Persistence features are enabled. If not provided, the existing value will be used.
  required final pulumi.Input<String> persistenceMode,

  /// The next time that a snapshot attempt is scheduled to occur.
  required final pulumi.Input<String> rdbNextSnapshotTime,

  /// Optional. Period between RDB snapshots. Snapshots will be attempted every period starting from the provided snapshot start time. For example, a start time of 01/01/2033 06:45 and SIX_HOURS snapshot period will do nothing until 01/01/2033, and then trigger snapshots every day at 06:45, 12:45, 18:45, and 00:45 the next day, and so on. If not provided, TWENTY_FOUR_HOURS will be used as default.
  required final pulumi.Input<String> rdbSnapshotPeriod,

  /// Optional. Date and time that the first snapshot was/will be attempted, and to which future snapshots will be aligned. If not provided, the current time will be used.
  required final pulumi.Input<String> rdbSnapshotStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistenceMode': persistenceMode,
      'rdbNextSnapshotTime': rdbNextSnapshotTime,
      'rdbSnapshotPeriod': rdbSnapshotPeriod,
      'rdbSnapshotStartTime': rdbSnapshotStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistenceMode: pulumi.decodeInput(
        map['persistenceMode'],
        pulumi.decodeString,
      ),
      rdbNextSnapshotTime: pulumi.decodeInput(
        map['rdbNextSnapshotTime'],
        pulumi.decodeString,
      ),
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
