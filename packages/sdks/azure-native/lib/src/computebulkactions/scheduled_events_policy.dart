// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_instances_down.dart';
import 'scheduled_events_additional_publishing_targets.dart';
import 'user_initiated_reboot.dart';
import 'user_initiated_redeploy.dart';

/// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations.
class const ScheduledEventsPolicy({
  /// The configuration parameters used while creating AllInstancesDown scheduled event setting creation.
  final pulumi.Input<AllInstancesDown?>? allInstancesDown,

  /// The configuration parameters used while publishing scheduledEventsAdditionalPublishingTargets.
  final pulumi.Input<ScheduledEventsAdditionalPublishingTargets?>?
  scheduledEventsAdditionalPublishingTargets,

  /// The configuration parameters used while creating userInitiatedReboot scheduled event setting creation.
  final pulumi.Input<UserInitiatedReboot?>? userInitiatedReboot,

  /// The configuration parameters used while creating userInitiatedRedeploy scheduled event setting creation.
  final pulumi.Input<UserInitiatedRedeploy?>? userInitiatedRedeploy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesDown':
          ?pulumi.Input.mapOptionalInputValue<
            AllInstancesDown,
            Map<String, dynamic>
          >(allInstancesDown, (value) => value.toMap()),
      'scheduledEventsAdditionalPublishingTargets':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsAdditionalPublishingTargets,
            Map<String, dynamic>
          >(
            scheduledEventsAdditionalPublishingTargets,
            (value) => value.toMap(),
          ),
      'userInitiatedReboot':
          ?pulumi.Input.mapOptionalInputValue<
            UserInitiatedReboot,
            Map<String, dynamic>
          >(userInitiatedReboot, (value) => value.toMap()),
      'userInitiatedRedeploy':
          ?pulumi.Input.mapOptionalInputValue<
            UserInitiatedRedeploy,
            Map<String, dynamic>
          >(userInitiatedRedeploy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesDown: pulumi.decodeOptionalObjectInput(
        map['allInstancesDown'],
        AllInstancesDown.fromMap,
      ),
      scheduledEventsAdditionalPublishingTargets: pulumi
          .decodeOptionalObjectInput(
            map['scheduledEventsAdditionalPublishingTargets'],
            ScheduledEventsAdditionalPublishingTargets.fromMap,
          ),
      userInitiatedReboot: pulumi.decodeOptionalObjectInput(
        map['userInitiatedReboot'],
        UserInitiatedReboot.fromMap,
      ),
      userInitiatedRedeploy: pulumi.decodeOptionalObjectInput(
        map['userInitiatedRedeploy'],
        UserInitiatedRedeploy.fromMap,
      ),
    );
  }
}
