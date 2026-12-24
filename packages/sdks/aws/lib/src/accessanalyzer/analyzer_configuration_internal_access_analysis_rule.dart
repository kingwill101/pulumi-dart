// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyzer_configuration_internal_access_analysis_rule_inclusion.dart';

class const AnalyzerConfigurationInternalAccessAnalysisRule({
  /// List of rules for the internal access analyzer containing criteria to include in analysis. Only resources that meet the rule criteria will generate findings. See `inclusion` Block for details.
  final pulumi.Input<
    List<AnalyzerConfigurationInternalAccessAnalysisRuleInclusion>?
  >?
  inclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalyzerConfigurationInternalAccessAnalysisRuleInclusion>,
            List<Map<String, dynamic>>
          >(
            inclusions,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyzerConfigurationInternalAccessAnalysisRuleInclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inclusions: pulumi.decodeOptionalInput(
        map['inclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalyzerConfigurationInternalAccessAnalysisRuleInclusion.fromMap,
        ),
      ),
    );
  }
}
