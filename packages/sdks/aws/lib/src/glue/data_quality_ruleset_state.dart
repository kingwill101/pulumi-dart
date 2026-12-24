// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_ruleset_target_table.dart';

/// Input properties used for looking up and filtering DataQualityRuleset resources.
class const DataQualityRulesetState({
  /// ARN of the Glue Data Quality Ruleset.
  final pulumi.Input<String?>? arn,

  /// Time and date that this data quality ruleset was created.
  final pulumi.Input<String?>? createdOn,

  /// Description of the data quality ruleset.
  final pulumi.Input<String?>? description,

  /// Time and date that this data quality ruleset was created.
  final pulumi.Input<String?>? lastModifiedOn,

  /// Name of the data quality ruleset.
  final pulumi.Input<String?>? name,

  /// When a ruleset was created from a recommendation run, this run ID is generated to link the two together.
  final pulumi.Input<String?>? recommendationRunId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Data Quality Definition Language (DQDL) ruleset. For more information, see the AWS Glue developer guide.
  final pulumi.Input<String?>? ruleset,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block specifying a target table associated with the data quality ruleset. See `targetTable` Block below.
  final pulumi.Input<DataQualityRulesetTargetTable?>? targetTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdOn': ?createdOn,
      'description': ?description,
      'lastModifiedOn': ?lastModifiedOn,
      'name': ?name,
      'recommendationRunId': ?recommendationRunId,
      'region': ?region,
      'ruleset': ?ruleset,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetTable':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityRulesetTargetTable,
            Map<String, dynamic>
          >(targetTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastModifiedOn: pulumi.decodeOptionalInput(
        map['lastModifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recommendationRunId: pulumi.decodeOptionalInput(
        map['recommendationRunId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleset: pulumi.decodeOptionalInput(map['ruleset'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetTable: pulumi.decodeOptionalObjectInput(
        map['targetTable'],
        DataQualityRulesetTargetTable.fromMap,
      ),
    );
  }
}
