// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_action_action.dart';
import 'event_action_event.dart';

/// Input properties used for looking up and filtering EventAction resources.
class const EventActionState({
  /// Describes the action to take.
  /// Described in `action` Configuration Block below.
  final pulumi.Input<EventActionAction?>? action,

  /// ARN of the event action.
  final pulumi.Input<String?>? arn,

  /// Date and time when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// Describes the event that triggers the `action`.
  /// Described in `event` Configuration Block below.
  final pulumi.Input<EventActionEvent?>? event,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Data and time when the resource was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            EventActionAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'arn': ?arn,
      'createdAt': ?createdAt,
      'event':
          ?pulumi.Input.mapOptionalInputValue<
            EventActionEvent,
            Map<String, dynamic>
          >(event, (value) => value.toMap()),
      'region': ?region,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        EventActionAction.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      event: pulumi.decodeOptionalObjectInput(
        map['event'],
        EventActionEvent.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
