// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventSource.
class const GetEventSourceResult({
  /// ARN of the partner event source
  final String? arn,

  /// Name of the SaaS partner that created the event source
  final String? createdBy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the event source
  final String? name,
  final String? namePrefix,
  final String? region,

  /// State of the event source (`ACTIVE` or `PENDING`)
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdBy': ?createdBy,
      'id': ?id,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
