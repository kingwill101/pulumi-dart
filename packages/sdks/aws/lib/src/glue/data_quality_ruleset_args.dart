// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_quality_ruleset_target_table.dart';

/// {@template pulumi_glue_data_quality_ruleset_data_quality_ruleset_args_doc}
/// The set of arguments for DataQualityRuleset.
/// {@endtemplate}
/// {@macro pulumi_glue_data_quality_ruleset_data_quality_ruleset_args_doc}
class const DataQualityRulesetArgs({
  /// Description of the data quality ruleset.
  final pulumi.Input<String?>? description,

  /// Name of the data quality ruleset.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Data Quality Definition Language (DQDL) ruleset. For more information, see the AWS Glue developer guide.
  required final pulumi.Input<String> ruleset,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block specifying a target table associated with the data quality ruleset. See `targetTable` Block below.
  final pulumi.Input<DataQualityRulesetTargetTable?>? targetTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'ruleset': ruleset,
      'tags': ?tags,
      'targetTable':
          ?pulumi.Input.mapOptionalInputValue<
            DataQualityRulesetTargetTable,
            Map<String, dynamic>
          >(targetTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleset: pulumi.decodeInput(map['ruleset'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetTable: pulumi.decodeOptionalObjectInput(
        map['targetTable'],
        DataQualityRulesetTargetTable.fromMap,
      ),
    );
  }
}
