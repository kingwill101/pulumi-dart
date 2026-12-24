// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_discovery_status_stat.dart';

class const AssetDiscoveryStatus({
  /// The duration of the last discovery run.
  final pulumi.Input<String?>? lastRunDuration,

  /// The start time of the last discovery run.
  final pulumi.Input<String?>? lastRunTime,

  /// Additional information about the current state.
  final pulumi.Input<String?>? message,

  /// Output only. Current state of the asset. Possible values: STATE_UNSPECIFIED, ACTIVE, CREATING, DELETING, ACTION_REQUIRED
  final pulumi.Input<String?>? state,

  /// Data Stats of the asset reported by discovery.
  final pulumi.Input<List<AssetDiscoveryStatusStat>?>? stats,

  /// Output only. The time when the asset was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRunDuration': ?lastRunDuration,
      'lastRunTime': ?lastRunTime,
      'message': ?message,
      'state': ?state,
      'stats':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetDiscoveryStatusStat>,
            List<Map<String, dynamic>>
          >(
            stats,
            (value) =>
                pulumi.Input.encodeList<
                  AssetDiscoveryStatusStat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRunDuration: pulumi.decodeOptionalInput(
        map['lastRunDuration'],
        pulumi.decodeString,
      ),
      lastRunTime: pulumi.decodeOptionalInput(
        map['lastRunTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stats: pulumi.decodeOptionalInput(
        map['stats'],
        (value) =>
            pulumi.decodeObjectList(value, AssetDiscoveryStatusStat.fromMap),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
