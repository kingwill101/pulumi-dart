// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'archive_rule_filter.dart';

/// {@template pulumi_accessanalyzer_archive_rule_archive_rule_args_doc}
/// The set of arguments for ArchiveRule.
/// {@endtemplate}
/// {@macro pulumi_accessanalyzer_archive_rule_archive_rule_args_doc}
class const ArchiveRuleArgs({
  /// Analyzer name.
  required final pulumi.Input<String> analyzerName,

  /// Filter criteria for the archive rule. See Filter for more details.
  required final pulumi.Input<List<ArchiveRuleFilter>> filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Rule name.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyzerName': analyzerName,
      'filters':
          pulumi.Input.mapInputValue<
            List<ArchiveRuleFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  ArchiveRuleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'ruleName': ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyzerName: pulumi.decodeInput(
        map['analyzerName'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, ArchiveRuleFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
