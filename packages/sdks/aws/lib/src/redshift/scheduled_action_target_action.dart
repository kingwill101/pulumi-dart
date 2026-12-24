// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_action_target_action_pause_cluster.dart';
import 'scheduled_action_target_action_resize_cluster.dart';
import 'scheduled_action_target_action_resume_cluster.dart';

class const ScheduledActionTargetAction({
  /// An action that runs a `PauseCluster` API operation. Documented below.
  final pulumi.Input<ScheduledActionTargetActionPauseCluster?>? pauseCluster,

  /// An action that runs a `ResizeCluster` API operation. Documented below.
  final pulumi.Input<ScheduledActionTargetActionResizeCluster?>? resizeCluster,

  /// An action that runs a `ResumeCluster` API operation. Documented below.
  final pulumi.Input<ScheduledActionTargetActionResumeCluster?>? resumeCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pauseCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledActionTargetActionPauseCluster,
            Map<String, dynamic>
          >(pauseCluster, (value) => value.toMap()),
      'resizeCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledActionTargetActionResizeCluster,
            Map<String, dynamic>
          >(resizeCluster, (value) => value.toMap()),
      'resumeCluster':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledActionTargetActionResumeCluster,
            Map<String, dynamic>
          >(resumeCluster, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pauseCluster: pulumi.decodeOptionalObjectInput(
        map['pauseCluster'],
        ScheduledActionTargetActionPauseCluster.fromMap,
      ),
      resizeCluster: pulumi.decodeOptionalObjectInput(
        map['resizeCluster'],
        ScheduledActionTargetActionResizeCluster.fromMap,
      ),
      resumeCluster: pulumi.decodeOptionalObjectInput(
        map['resumeCluster'],
        ScheduledActionTargetActionResumeCluster.fromMap,
      ),
    );
  }
}
