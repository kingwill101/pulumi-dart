// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_recovery_config_scheduled_snapshots_config.dart';

class const GetEnvironmentConfigRecoveryConfig({
  /// The configuration settings for scheduled snapshots.
  required final pulumi.Input<
    List<GetEnvironmentConfigRecoveryConfigScheduledSnapshotsConfig>
  >
  scheduledSnapshotsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduledSnapshotsConfigs':
          pulumi.Input.mapInputValue<
            List<GetEnvironmentConfigRecoveryConfigScheduledSnapshotsConfig>,
            List<Map<String, dynamic>>
          >(
            scheduledSnapshotsConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigRecoveryConfigScheduledSnapshotsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledSnapshotsConfigs: pulumi.decodeInput(
        map['scheduledSnapshotsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigRecoveryConfigScheduledSnapshotsConfig.fromMap,
        ),
      ),
    );
  }
}
