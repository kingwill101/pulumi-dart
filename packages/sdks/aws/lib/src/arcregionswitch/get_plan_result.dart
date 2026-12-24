// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPlan.
class const GetPlanResult({
  final String? arn,

  /// Description of the plan.
  final String? description,

  /// Execution role ARN for the plan.
  final String? executionRole,

  /// Name of the plan.
  final String? name,

  /// Owner of the plan.
  final String? owner,

  /// Primary region for the plan.
  final String? primaryRegion,

  /// Recovery approach for the plan.
  final String? recoveryApproach,

  /// Recovery time objective in minutes.
  final int? recoveryTimeObjectiveMinutes,
  final String? region,

  /// List of regions included in the plan.
  final List<String>? regions,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Timestamp when the plan was last updated (RFC3339 format).
  final String? updatedAt,

  /// Version of the plan.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'executionRole': ?executionRole,
      'name': ?name,
      'owner': ?owner,
      'primaryRegion': ?primaryRegion,
      'recoveryApproach': ?recoveryApproach,
      'recoveryTimeObjectiveMinutes': ?recoveryTimeObjectiveMinutes,
      'region': ?region,
      'regions': ?regions,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      executionRole: pulumi.decodeOptional(
        map['executionRole'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      primaryRegion: pulumi.decodeOptional(
        map['primaryRegion'],
        pulumi.decodeString,
      ),
      recoveryApproach: pulumi.decodeOptional(
        map['recoveryApproach'],
        pulumi.decodeString,
      ),
      recoveryTimeObjectiveMinutes: pulumi.decodeOptional(
        map['recoveryTimeObjectiveMinutes'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
