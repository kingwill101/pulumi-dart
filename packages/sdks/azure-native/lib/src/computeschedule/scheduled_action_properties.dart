// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_properties.dart';
import 'scheduled_actions_schedule.dart';

/// Scheduled action properties
class ScheduledActionProperties {
  /// The action the scheduled action should perform in the resources
  final pulumi.Input<dynamic> actionType;

  /// Tell if the scheduled action is disabled or not
  final pulumi.Input<bool?>? disabled;

  /// The time when the scheduled action is supposed to stop scheduling
  final pulumi.Input<String?>? endTime;

  /// The notification settings for the scheduled action
  final pulumi.Input<List<NotificationProperties>> notificationSettings;

  /// The type of resource the scheduled action is targeting
  final pulumi.Input<dynamic> resourceType;

  /// The schedule the scheduled action is supposed to follow
  final pulumi.Input<ScheduledActionsSchedule> schedule;

  /// The time which the scheduled action is supposed to start running
  final pulumi.Input<String> startTime;

  /// Creates a new [ScheduledActionProperties].
  /// [actionType] The action the scheduled action should perform in the resources
  /// [disabled] Tell if the scheduled action is disabled or not
  /// [endTime] The time when the scheduled action is supposed to stop scheduling
  /// [notificationSettings] The notification settings for the scheduled action
  /// [resourceType] The type of resource the scheduled action is targeting
  /// [schedule] The schedule the scheduled action is supposed to follow
  /// [startTime] The time which the scheduled action is supposed to start running
  new({
    required this.actionType,
    pulumi.Input<bool?>? disabled,
    this.endTime,
    required this.notificationSettings,
    required this.resourceType,
    required this.schedule,
    required this.startTime,
  }) : disabled = disabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'disabled': ?disabled,
      'endTime': ?endTime,
      'notificationSettings':
          pulumi.Input.mapInputValue<
            List<NotificationProperties>,
            List<Map<String, dynamic>>
          >(
            notificationSettings,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': resourceType,
      'schedule':
          pulumi.Input.mapInputValue<
            ScheduledActionsSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], (value) => value),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      notificationSettings: pulumi.decodeInput(
        map['notificationSettings'],
        (value) =>
            pulumi.decodeObjectList(value, NotificationProperties.fromMap),
      ),
      resourceType: pulumi.decodeInput(map['resourceType'], (value) => value),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        ScheduledActionsSchedule.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
