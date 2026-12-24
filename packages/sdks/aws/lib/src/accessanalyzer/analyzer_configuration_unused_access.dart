// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyzer_configuration_unused_access_analysis_rule.dart';

class const AnalyzerConfigurationUnusedAccess({
  /// Information about analysis rules for the analyzer. Analysis rules determine which entities will generate findings based on the criteria you define when you create the rule. See `analysisRule` Block for Unused Access Analyzer for details.
  final pulumi.Input<AnalyzerConfigurationUnusedAccessAnalysisRule?>?
  analysisRule,

  /// Specified access age in days for which to generate findings for unused access.
  final pulumi.Input<int?>? unusedAccessAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisRule':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyzerConfigurationUnusedAccessAnalysisRule,
            Map<String, dynamic>
          >(analysisRule, (value) => value.toMap()),
      'unusedAccessAge': ?unusedAccessAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisRule: pulumi.decodeOptionalObjectInput(
        map['analysisRule'],
        AnalyzerConfigurationUnusedAccessAnalysisRule.fromMap,
      ),
      unusedAccessAge: pulumi.decodeOptionalInput(
        map['unusedAccessAge'],
        pulumi.decodeInt,
      ),
    );
  }
}
