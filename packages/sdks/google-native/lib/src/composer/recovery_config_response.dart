// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_snapshots_config_response.dart';

/// The Recovery settings of an environment.
class const RecoveryConfigResponse({
  /// Optional. The configuration for scheduled snapshot creation mechanism.
  required final pulumi.Input<ScheduledSnapshotsConfigResponse>
  scheduledSnapshotsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduledSnapshotsConfig':
          pulumi.Input.mapInputValue<
            ScheduledSnapshotsConfigResponse,
            Map<String, dynamic>
          >(scheduledSnapshotsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledSnapshotsConfig: pulumi.decodeObjectInput(
        map['scheduledSnapshotsConfig'],
        ScheduledSnapshotsConfigResponse.fromMap,
      ),
    );
  }
}
