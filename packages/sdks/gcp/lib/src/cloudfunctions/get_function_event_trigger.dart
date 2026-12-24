// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_event_trigger_failure_policy.dart';

class const GetFunctionEventTrigger({
  /// The type of event to observe. For example: `"google.storage.object.finalize"`.
  /// See the documentation on [calling Cloud Functions](https://cloud.google.com/functions/docs/calling/)
  /// for a full reference of accepted triggers.
  required final pulumi.Input<String> eventType,

  /// Policy for failed executions. Structure is documented below.
  required final pulumi.Input<List<GetFunctionEventTriggerFailurePolicy>>
  failurePolicies,

  /// The name of the resource whose events are being observed, for example, `"myBucket"`
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'failurePolicies':
          pulumi.Input.mapInputValue<
            List<GetFunctionEventTriggerFailurePolicy>,
            List<Map<String, dynamic>>
          >(
            failurePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionEventTriggerFailurePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      failurePolicies: pulumi.decodeInput(
        map['failurePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionEventTriggerFailurePolicy.fromMap,
        ),
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
