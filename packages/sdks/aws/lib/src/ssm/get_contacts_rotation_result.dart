// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contacts_rotation_recurrence.dart';

/// Result data returned by getContactsRotation.
class const GetContactsRotationResult({
  final String? arn,

  /// ARNs of the contacts to add to the rotation. The order in which you list the contacts is their shift order in the rotation schedule.
  final List<String>? contactIds,
  final String? id,

  /// The name for the rotation.
  final String? name,

  /// Information about when an on-call rotation is in effect and how long the rotation period lasts.
  final List<GetContactsRotationRecurrence>? recurrences,
  final String? region,

  /// The date and time, in RFC 3339 format, that the rotation goes into effect.
  final String? startTime,

  /// A map of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The time zone to base the rotation’s activity on in Internet Assigned Numbers Authority (IANA) format.
  final String? timeZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'contactIds': ?contactIds,
      'id': ?id,
      'name': ?name,
      'recurrences': ?switch (recurrences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContactsRotationRecurrence,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'startTime': ?startTime,
      'tags': ?tags,
      'timeZoneId': ?timeZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      contactIds: pulumi.decodeOptional(
        map['contactIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recurrences: pulumi.decodeOptional(
        map['recurrences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactsRotationRecurrence.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZoneId: pulumi.decodeOptional(map['timeZoneId'], pulumi.decodeString),
    );
  }
}
