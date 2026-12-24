// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_instances_down_response.dart';
import 'scheduled_events_additional_publishing_targets_response.dart';
import 'user_initiated_reboot_response.dart';
import 'user_initiated_redeploy_response.dart';

/// Specifies Redeploy, Reboot and ScheduledEventsAdditionalPublishingTargets Scheduled Event related configurations.
class const ScheduledEventsPolicyResponse({
  /// The configuration parameters used while creating AllInstancesDown scheduled event setting creation.
  final pulumi.Input<AllInstancesDownResponse?>? allInstancesDown,

  /// The configuration parameters used while publishing scheduledEventsAdditionalPublishingTargets.
  final pulumi.Input<ScheduledEventsAdditionalPublishingTargetsResponse?>?
  scheduledEventsAdditionalPublishingTargets,

  /// The configuration parameters used while creating userInitiatedReboot scheduled event setting creation.
  final pulumi.Input<UserInitiatedRebootResponse?>? userInitiatedReboot,

  /// The configuration parameters used while creating userInitiatedRedeploy scheduled event setting creation.
  final pulumi.Input<UserInitiatedRedeployResponse?>? userInitiatedRedeploy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesDown':
          ?pulumi.Input.mapOptionalInputValue<
            AllInstancesDownResponse,
            Map<String, dynamic>
          >(allInstancesDown, (value) => value.toMap()),
      'scheduledEventsAdditionalPublishingTargets':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledEventsAdditionalPublishingTargetsResponse,
            Map<String, dynamic>
          >(
            scheduledEventsAdditionalPublishingTargets,
            (value) => value.toMap(),
          ),
      'userInitiatedReboot':
          ?pulumi.Input.mapOptionalInputValue<
            UserInitiatedRebootResponse,
            Map<String, dynamic>
          >(userInitiatedReboot, (value) => value.toMap()),
      'userInitiatedRedeploy':
          ?pulumi.Input.mapOptionalInputValue<
            UserInitiatedRedeployResponse,
            Map<String, dynamic>
          >(userInitiatedRedeploy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesDown: pulumi.decodeOptionalObjectInput(
        map['allInstancesDown'],
        AllInstancesDownResponse.fromMap,
      ),
      scheduledEventsAdditionalPublishingTargets: pulumi
          .decodeOptionalObjectInput(
            map['scheduledEventsAdditionalPublishingTargets'],
            ScheduledEventsAdditionalPublishingTargetsResponse.fromMap,
          ),
      userInitiatedReboot: pulumi.decodeOptionalObjectInput(
        map['userInitiatedReboot'],
        UserInitiatedRebootResponse.fromMap,
      ),
      userInitiatedRedeploy: pulumi.decodeOptionalObjectInput(
        map['userInitiatedRedeploy'],
        UserInitiatedRedeployResponse.fromMap,
      ),
    );
  }
}
