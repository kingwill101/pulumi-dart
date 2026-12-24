// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'persistence_config_persistence_mode_redis_v1beta1.dart';
import 'persistence_config_rdb_snapshot_period_redis_v1beta1.dart';

/// Configuration of the persistence functionality.
class const PersistenceConfigRedisV1beta1({
  /// Optional. Controls whether Persistence features are enabled. If not provided, the existing value will be used.
  final pulumi.Input<PersistenceConfigPersistenceModeRedisV1beta1?>?
  persistenceMode,

  /// Optional. Period between RDB snapshots. Snapshots will be attempted every period starting from the provided snapshot start time. For example, a start time of 01/01/2033 06:45 and SIX_HOURS snapshot period will do nothing until 01/01/2033, and then trigger snapshots every day at 06:45, 12:45, 18:45, and 00:45 the next day, and so on. If not provided, TWENTY_FOUR_HOURS will be used as default.
  final pulumi.Input<PersistenceConfigRdbSnapshotPeriodRedisV1beta1?>?
  rdbSnapshotPeriod,

  /// Optional. Date and time that the first snapshot was/will be attempted, and to which future snapshots will be aligned. If not provided, the current time will be used.
  final pulumi.Input<String?>? rdbSnapshotStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistenceMode':
          ?pulumi.Input.mapOptionalInputValue<
            PersistenceConfigPersistenceModeRedisV1beta1,
            String
          >(persistenceMode, (value) => value.wireValue),
      'rdbSnapshotPeriod':
          ?pulumi.Input.mapOptionalInputValue<
            PersistenceConfigRdbSnapshotPeriodRedisV1beta1,
            String
          >(rdbSnapshotPeriod, (value) => value.wireValue),
      'rdbSnapshotStartTime': ?rdbSnapshotStartTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistenceMode: pulumi.decodeEnumOptionalInput(
        map['persistenceMode'],
        PersistenceConfigPersistenceModeRedisV1beta1.fromValue,
      ),
      rdbSnapshotPeriod: pulumi.decodeEnumOptionalInput(
        map['rdbSnapshotPeriod'],
        PersistenceConfigRdbSnapshotPeriodRedisV1beta1.fromValue,
      ),
      rdbSnapshotStartTime: pulumi.decodeOptionalInput(
        map['rdbSnapshotStartTime'],
        pulumi.decodeString,
      ),
    );
  }
}
