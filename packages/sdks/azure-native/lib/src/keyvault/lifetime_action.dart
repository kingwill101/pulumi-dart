// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action.dart';
import 'trigger.dart';

class const LifetimeAction({
  /// The action of key rotation policy lifetimeAction.
  final pulumi.Input<Action?>? action,

  /// The trigger of key rotation policy lifetimeAction.
  final pulumi.Input<Trigger?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<Action, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<Trigger, Map<String, dynamic>>(
            trigger,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(map['action'], Action.fromMap),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        Trigger.fromMap,
      ),
    );
  }
}
