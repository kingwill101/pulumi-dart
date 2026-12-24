// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_event_trigger_event_filter.dart';

class const GetFunctionEventTrigger({
  /// Criteria used to filter events.
  required final pulumi.Input<List<GetFunctionEventTriggerEventFilter>>
  eventFilters,

  /// Required. The type of event to observe.
  required final pulumi.Input<String> eventType,

  /// The name of a Pub/Sub topic in the same project that will be used
  /// as the transport topic for the event delivery.
  required final pulumi.Input<String> pubsubTopic,

  /// Describes the retry policy in case of function's execution failure.
  /// Retried execution is charged as any other execution. Possible values: ["RETRY_POLICY_UNSPECIFIED", "RETRY_POLICY_DO_NOT_RETRY", "RETRY_POLICY_RETRY"]
  required final pulumi.Input<String> retryPolicy,

  /// Optional. The email of the trigger's service account. The service account
  /// must have permission to invoke Cloud Run services. If empty, defaults to the
  /// Compute Engine default service account: {project_number}-compute@developer.gserviceaccount.com.
  required final pulumi.Input<String> serviceAccountEmail,

  /// Output only. The resource name of the Eventarc trigger.
  required final pulumi.Input<String> trigger,

  /// The region that the trigger will be in. The trigger will only receive
  /// events originating in this region. It can be the same
  /// region as the function, a different region or multi-region, or the global
  /// region. If not provided, defaults to the same region as the function.
  required final pulumi.Input<String> triggerRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventFilters':
          pulumi.Input.mapInputValue<
            List<GetFunctionEventTriggerEventFilter>,
            List<Map<String, dynamic>>
          >(
            eventFilters,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionEventTriggerEventFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventType': eventType,
      'pubsubTopic': pubsubTopic,
      'retryPolicy': retryPolicy,
      'serviceAccountEmail': serviceAccountEmail,
      'trigger': trigger,
      'triggerRegion': triggerRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventFilters: pulumi.decodeInput(
        map['eventFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionEventTriggerEventFilter.fromMap,
        ),
      ),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      pubsubTopic: pulumi.decodeInput(map['pubsubTopic'], pulumi.decodeString),
      retryPolicy: pulumi.decodeInput(map['retryPolicy'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      trigger: pulumi.decodeInput(map['trigger'], pulumi.decodeString),
      triggerRegion: pulumi.decodeInput(
        map['triggerRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
