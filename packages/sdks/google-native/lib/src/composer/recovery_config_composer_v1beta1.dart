// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_snapshots_config_composer_v1beta1.dart';

/// The Recovery settings of an environment.
class const RecoveryConfigComposerV1beta1({
  /// Optional. The configuration for scheduled snapshot creation mechanism.
  final pulumi.Input<ScheduledSnapshotsConfigComposerV1beta1?>?
  scheduledSnapshotsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduledSnapshotsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledSnapshotsConfigComposerV1beta1,
            Map<String, dynamic>
          >(scheduledSnapshotsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledSnapshotsConfig: pulumi.decodeOptionalObjectInput(
        map['scheduledSnapshotsConfig'],
        ScheduledSnapshotsConfigComposerV1beta1.fromMap,
      ),
    );
  }
}
