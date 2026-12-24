// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_response.dart';
import 'trigger_response.dart';

class const LifetimeActionResponse({
  /// The action of key rotation policy lifetimeAction.
  final pulumi.Input<ActionResponse?>? action,

  /// The trigger of key rotation policy lifetimeAction.
  final pulumi.Input<TriggerResponse?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            ActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerResponse,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        ActionResponse.fromMap,
      ),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        TriggerResponse.fromMap,
      ),
    );
  }
}
