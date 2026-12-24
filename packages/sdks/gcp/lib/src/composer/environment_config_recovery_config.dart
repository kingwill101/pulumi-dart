// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_recovery_config_scheduled_snapshots_config.dart';

class const EnvironmentConfigRecoveryConfig({
  /// The configuration settings for scheduled snapshots.
  final pulumi.Input<EnvironmentConfigRecoveryConfigScheduledSnapshotsConfig?>?
  scheduledSnapshotsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduledSnapshotsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentConfigRecoveryConfigScheduledSnapshotsConfig,
            Map<String, dynamic>
          >(scheduledSnapshotsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledSnapshotsConfig: pulumi.decodeOptionalObjectInput(
        map['scheduledSnapshotsConfig'],
        EnvironmentConfigRecoveryConfigScheduledSnapshotsConfig.fromMap,
      ),
    );
  }
}
