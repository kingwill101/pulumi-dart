// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_action_action.dart';
import 'event_action_event.dart';

/// {@template pulumi_dataexchange_event_action_event_action_args_doc}
/// The set of arguments for EventAction.
/// {@endtemplate}
/// {@macro pulumi_dataexchange_event_action_event_action_args_doc}
class const EventActionArgs({
  /// Describes the action to take.
  /// Described in `action` Configuration Block below.
  required final pulumi.Input<EventActionAction> action,

  /// Describes the event that triggers the `action`.
  /// Described in `event` Configuration Block below.
  required final pulumi.Input<EventActionEvent> event,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<EventActionAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'event':
          pulumi.Input.mapInputValue<EventActionEvent, Map<String, dynamic>>(
            event,
            (value) => value.toMap(),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        EventActionAction.fromMap,
      ),
      event: pulumi.decodeObjectInput(map['event'], EventActionEvent.fromMap),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
