// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_destination.dart';
import 'trigger_matching_criteria.dart';
import 'trigger_retry_policy.dart';
import 'trigger_transport.dart';

/// Input properties used for looking up and filtering Trigger resources.
class const TriggerState({
  /// Optional. The name of the channel associated with the trigger in `projects/{project}/locations/{location}/channels/{channel}` format. You must provide a channel to receive events from Eventarc SaaS partners.
  final pulumi.Input<String?>? channel,

  /// Output only. The reason(s) why a trigger is in FAILED state.
  final pulumi.Input<Map<String, String>?>? conditions,

  /// Output only. The creation time.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Required. Destination specifies where the events should be sent to.
  /// Structure is documented below.
  final pulumi.Input<TriggerDestination?>? destination,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Output only. This checksum is computed by the server based on the value of other fields, and may be sent only on create requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Optional. EventDataContentType specifies the type of payload in MIME format that is expected from the CloudEvent data field. This is set to `application/json` if the value is not defined.
  final pulumi.Input<String?>? eventDataContentType,

  /// Optional. User labels attached to the triggers that can be used to group resources.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Required. null The list of filters that applies to event attributes. Only events that match all the provided filters will be sent to the destination.
  /// Structure is documented below.
  final pulumi.Input<List<TriggerMatchingCriteria>?>? matchingCriterias,

  /// Required. The resource name of the trigger. Must be unique within the location on the project.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The retry policy configuration for the Trigger.
  /// Can only be set with Cloud Run destinations.
  /// Structure is documented below.
  final pulumi.Input<TriggerRetryPolicy?>? retryPolicy,

  /// Optional. The IAM service account email associated with the trigger. The service account represents the identity of the trigger. The principal who calls this API must have `iam.serviceAccounts.actAs` permission in the service account. See https://cloud.google.com/iam/docs/understanding-service-accounts#sa_common for more information. For Cloud Run destinations, this service account is used to generate identity tokens when invoking the service. See https://cloud.google.com/run/docs/triggering/pubsub-push#create-service-account for information on how to invoke authenticated Cloud Run services. In order to create Audit Log triggers, the service account should also have `roles/eventarc.eventReceiver` IAM role.
  final pulumi.Input<String?>? serviceAccount,

  /// Optional. In order to deliver messages, Eventarc may use other GCP products as transport intermediary. This field contains a reference to that transport intermediary. This information can be used for debugging purposes.
  /// Structure is documented below.
  final pulumi.Input<TriggerTransport?>? transport,

  /// Output only. Server assigned unique identifier for the trigger. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final pulumi.Input<String?>? uid,

  /// Output only. The last-modified time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': ?channel,
      'conditions': ?conditions,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'eventDataContentType': ?eventDataContentType,
      'labels': ?labels,
      'location': ?location,
      'matchingCriterias':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerMatchingCriteria>,
            List<Map<String, dynamic>>
          >(
            matchingCriterias,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerMatchingCriteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerRetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'transport':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerTransport,
            Map<String, dynamic>
          >(transport, (value) => value.toMap()),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        TriggerDestination.fromMap,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      eventDataContentType: pulumi.decodeOptionalInput(
        map['eventDataContentType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      matchingCriterias: pulumi.decodeOptionalInput(
        map['matchingCriterias'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerMatchingCriteria.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        TriggerRetryPolicy.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      transport: pulumi.decodeOptionalObjectInput(
        map['transport'],
        TriggerTransport.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
