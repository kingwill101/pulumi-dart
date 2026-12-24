// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_framework_control_set.dart';

/// Result data returned by getFramework.
class const GetFrameworkResult({
  /// ARN of the framework.
  final String? arn,

  /// Compliance type that the framework supports.
  final String? complianceType,

  /// Control sets associated with the framework.
  final List<GetFrameworkControlSet>? controlSets,

  /// Description of the framework.
  final String? description,
  final String? frameworkType,

  /// Unique identifier for the framework.
  final String? id,
  final String? name,
  final String? region,

  /// Map of tags assigned to the framework.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'complianceType': ?complianceType,
      'controlSets': ?switch (controlSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFrameworkControlSet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'description': ?description,
      'frameworkType': ?frameworkType,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      complianceType: pulumi.decodeOptional(
        map['complianceType'],
        pulumi.decodeString,
      ),
      controlSets: pulumi.decodeOptional(
        map['controlSets'],
        (value) =>
            pulumi.decodeObjectList(value, GetFrameworkControlSet.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      frameworkType: pulumi.decodeOptional(
        map['frameworkType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
