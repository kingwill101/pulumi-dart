// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_response.dart';
import 'event_filter_response.dart';
import 'transport_response.dart';

/// Result data returned by getTrigger.
class const GetTriggerResult({
  /// Optional. The name of the channel associated with the trigger in `projects/{project}/locations/{location}/channels/{channel}` format. You must provide a channel to receive events from Eventarc SaaS partners.
  final String? channel,

  /// The reason(s) why a trigger is in FAILED state.
  final Map<String, String>? conditions,

  /// The creation time.
  final String? createTime,

  /// Destination specifies where the events should be sent to.
  final DestinationResponse? destination,

  /// This checksum is computed by the server based on the value of other fields, and might be sent only on create requests to ensure that the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. EventDataContentType specifies the type of payload in MIME format that is expected from the CloudEvent data field. This is set to `application/json` if the value is not defined.
  final String? eventDataContentType,

  /// Unordered list. The list of filters that applies to event attributes. Only events that match all the provided filters are sent to the destination.
  final List<EventFilterResponse>? eventFilters,

  /// Optional. User labels attached to the triggers that can be used to group resources.
  final Map<String, String>? labels,

  /// The resource name of the trigger. Must be unique within the location of the project and must be in `projects/{project}/locations/{location}/triggers/{trigger}` format.
  final String? name,

  /// Optional. The IAM service account email associated with the trigger. The service account represents the identity of the trigger. The `iam.serviceAccounts.actAs` permission must be granted on the service account to allow a principal to impersonate the service account. For more information, see the [Roles and permissions](/eventarc/docs/all-roles-permissions) page specific to the trigger destination.
  final String? serviceAccount,

  /// Optional. To deliver messages, Eventarc might use other Google Cloud products as a transport intermediary. This field contains a reference to that transport intermediary. This information can be used for debugging purposes.
  final TransportResponse? transport,

  /// Server-assigned unique identifier for the trigger. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final String? uid,

  /// The last-modified time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': ?channel,
      'conditions': ?conditions,
      'createTime': ?createTime,
      'destination': ?destination?.toMap(),
      'etag': ?etag,
      'eventDataContentType': ?eventDataContentType,
      'eventFilters': ?switch (eventFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EventFilterResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'name': ?name,
      'serviceAccount': ?serviceAccount,
      'transport': ?transport?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeOptional(map['channel'], pulumi.decodeString),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        DestinationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventDataContentType: pulumi.decodeOptional(
        map['eventDataContentType'],
        pulumi.decodeString,
      ),
      eventFilters: pulumi.decodeOptional(
        map['eventFilters'],
        (value) => pulumi.decodeObjectList(value, EventFilterResponse.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      transport: pulumi.decodeNullableObject(
        map['transport'],
        TransportResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
