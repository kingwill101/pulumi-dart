// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_rotation_recurrence.dart';

/// {@template pulumi_ssm_contacts_rotation_contacts_rotation_args_doc}
/// The set of arguments for ContactsRotation.
/// {@endtemplate}
/// {@macro pulumi_ssm_contacts_rotation_contacts_rotation_args_doc}
class const ContactsRotationArgs({
  /// ARNs of the contacts to add to the rotation. The order in which you list the contacts is their shift order in the rotation schedule.
  required final pulumi.Input<List<String>> contactIds,

  /// The name for the rotation.
  final pulumi.Input<String?>? name,

  /// Information about when an on-call rotation is in effect and how long the rotation period lasts. Exactly one of either `dailySettings`, `monthlySettings`, or `weeklySettings` must be populated. See Recurrence for more details.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<ContactsRotationRecurrence> recurrence,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The date and time, in RFC 3339 format, that the rotation goes into effect.
  final pulumi.Input<String?>? startTime,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The time zone to base the rotation’s activity on in Internet Assigned Numbers Authority (IANA) format.
  required final pulumi.Input<String> timeZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactIds': contactIds,
      'name': ?name,
      'recurrence':
          pulumi.Input.mapInputValue<
            ContactsRotationRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'region': ?region,
      'startTime': ?startTime,
      'tags': ?tags,
      'timeZoneId': timeZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactIds: pulumi.decodeInput(
        map['contactIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recurrence: pulumi.decodeObjectInput(
        map['recurrence'],
        ContactsRotationRecurrence.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZoneId: pulumi.decodeInput(map['timeZoneId'], pulumi.decodeString),
    );
  }
}
