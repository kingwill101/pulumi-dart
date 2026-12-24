// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_event_trigger_failure_policy.dart';

class const FunctionEventTrigger({
  /// The type of event to observe. For example: `"google.storage.object.finalize"`.
  /// See the documentation on [calling Cloud Functions](https://cloud.google.com/functions/docs/calling/) for a
  /// full reference of accepted triggers.
  required final pulumi.Input<String> eventType,

  /// Specifies policy for failed executions. Structure is documented below.
  final pulumi.Input<FunctionEventTriggerFailurePolicy?>? failurePolicy,

  /// Required. The name or partial URI of the resource from
  /// which to observe events. For example, `"myBucket"` or `"projects/my-project/topics/my-topic"`
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'failurePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEventTriggerFailurePolicy,
            Map<String, dynamic>
          >(failurePolicy, (value) => value.toMap()),
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      failurePolicy: pulumi.decodeOptionalObjectInput(
        map['failurePolicy'],
        FunctionEventTriggerFailurePolicy.fromMap,
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
