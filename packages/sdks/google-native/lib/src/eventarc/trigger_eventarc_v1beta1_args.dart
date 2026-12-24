// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_eventarc_v1beta1.dart';
import 'matching_criteria.dart';

/// {@template pulumi_eventarc_v1beta1_trigger_eventarc_v1beta1_args_doc}
/// The set of arguments for Trigger.
/// {@endtemplate}
/// {@macro pulumi_eventarc_v1beta1_trigger_eventarc_v1beta1_args_doc}
class const TriggerEventarcV1beta1Args({
  /// Destination specifies where the events should be sent to.
  required final pulumi.Input<DestinationEventarcV1beta1> destination,

  /// Optional. User labels attached to the triggers that can be used to group resources.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Unordered list. The criteria by which events are filtered. Only events that match with this criteria will be sent to the destination.
  required final pulumi.Input<List<MatchingCriteria>> matchingCriteria,

  /// The resource name of the trigger. Must be unique within the location on the project and must in `projects/{project}/locations/{location}/triggers/{trigger}` format.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. The IAM service account email associated with the trigger. The service account represents the identity of the trigger. The principal who calls this API must have `iam.serviceAccounts.actAs` permission in the service account. See https://cloud.google.com/iam/docs/understanding-service-accounts?hl=en#sa_common for more information. For Cloud Run destinations, this service account is used to generate identity tokens when invoking the service. See https://cloud.google.com/run/docs/triggering/pubsub-push#create-service-account for information on how to invoke authenticated Cloud Run services. In order to create Audit Log triggers, the service account should also have 'eventarc.events.receiveAuditLogV1Written' permission.
  final pulumi.Input<String?>? serviceAccount,

  /// Required. The user-provided ID to be assigned to the trigger.
  required final pulumi.Input<String> triggerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            DestinationEventarcV1beta1,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'matchingCriteria':
          pulumi.Input.mapInputValue<
            List<MatchingCriteria>,
            List<Map<String, dynamic>>
          >(
            matchingCriteria,
            (value) =>
                pulumi.Input.encodeList<MatchingCriteria, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
      'project': ?project,
      'serviceAccount': ?serviceAccount,
      'triggerId': triggerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        DestinationEventarcV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      matchingCriteria: pulumi.decodeInput(
        map['matchingCriteria'],
        (value) => pulumi.decodeObjectList(value, MatchingCriteria.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
    );
  }
}
