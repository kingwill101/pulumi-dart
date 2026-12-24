// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyzer_configuration_unused_access_analysis_rule_exclusion.dart';

class const AnalyzerConfigurationUnusedAccessAnalysisRule({
  /// List of rules for the analyzer containing criteria to exclude from analysis. Entities that meet the rule criteria will not generate findings. See `exclusion` Block for details.
  final pulumi.Input<
    List<AnalyzerConfigurationUnusedAccessAnalysisRuleExclusion>?
  >?
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalyzerConfigurationUnusedAccessAnalysisRuleExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyzerConfigurationUnusedAccessAnalysisRuleExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalyzerConfigurationUnusedAccessAnalysisRuleExclusion.fromMap,
        ),
      ),
    );
  }
}
