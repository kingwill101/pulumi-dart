// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getContact.
class const GetContactResult({
  /// A unique and identifiable alias of the contact or escalation plan.
  final String? alias,
  final String? arn,

  /// Full friendly name of the contact or escalation plan.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Map of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The type of contact engaged. A single contact is type `PERSONAL` and an escalation plan is type `ESCALATION`.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'arn': ?arn,
      'displayName': ?displayName,
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
