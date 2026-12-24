// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_snapshots_config.dart';

/// The Recovery settings of an environment.
class const RecoveryConfig({
  /// Optional. The configuration for scheduled snapshot creation mechanism.
  final pulumi.Input<ScheduledSnapshotsConfig?>? scheduledSnapshotsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduledSnapshotsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledSnapshotsConfig,
            Map<String, dynamic>
          >(scheduledSnapshotsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledSnapshotsConfig: pulumi.decodeOptionalObjectInput(
        map['scheduledSnapshotsConfig'],
        ScheduledSnapshotsConfig.fromMap,
      ),
    );
  }
}
