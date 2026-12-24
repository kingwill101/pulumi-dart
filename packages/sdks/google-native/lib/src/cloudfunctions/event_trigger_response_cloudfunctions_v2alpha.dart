// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_filter_response_cloudfunctions_v2alpha.dart';

/// Describes EventTrigger, used to request events to be sent from another service.
class const EventTriggerResponseCloudfunctionsV2alpha({
  /// Optional. The name of the channel associated with the trigger in `projects/{project}/locations/{location}/channels/{channel}` format. You must provide a channel to receive events from Eventarc SaaS partners.
  required final pulumi.Input<String> channel,

  /// Criteria used to filter events.
  required final pulumi.Input<List<EventFilterResponseCloudfunctionsV2alpha>>
  eventFilters,

  /// The type of event to observe. For example: `google.cloud.audit.log.v1.written` or `google.cloud.pubsub.topic.v1.messagePublished`.
  required final pulumi.Input<String> eventType,

  /// Optional. The name of a Pub/Sub topic in the same project that will be used as the transport topic for the event delivery. Format: `projects/{project}/topics/{topic}`. This is only valid for events of type `google.cloud.pubsub.topic.v1.messagePublished`. The topic provided here will not be deleted at function deletion.
  required final pulumi.Input<String> pubsubTopic,

  /// Optional. If unset, then defaults to ignoring failures (i.e. not retrying them).
  required final pulumi.Input<String> retryPolicy,

  /// Optional. The email of the trigger's service account. The service account must have permission to invoke Cloud Run services, the permission is `run.routes.invoke`. If empty, defaults to the Compute Engine default service account: `{project_number}-compute@developer.gserviceaccount.com`.
  required final pulumi.Input<String> serviceAccountEmail,

  /// The resource name of the Eventarc trigger. The format of this field is `projects/{project}/locations/{region}/triggers/{trigger}`.
  required final pulumi.Input<String> trigger,

  /// The region that the trigger will be in. The trigger will only receive events originating in this region. It can be the same region as the function, a different region or multi-region, or the global region. If not provided, defaults to the same region as the function.
  required final pulumi.Input<String> triggerRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'eventFilters':
          pulumi.Input.mapInputValue<
            List<EventFilterResponseCloudfunctionsV2alpha>,
            List<Map<String, dynamic>>
          >(
            eventFilters,
            (value) =>
                pulumi.Input.encodeList<
                  EventFilterResponseCloudfunctionsV2alpha,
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
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      eventFilters: pulumi.decodeInput(
        map['eventFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          EventFilterResponseCloudfunctionsV2alpha.fromMap,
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
