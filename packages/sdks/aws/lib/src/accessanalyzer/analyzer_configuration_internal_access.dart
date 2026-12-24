// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyzer_configuration_internal_access_analysis_rule.dart';

class const AnalyzerConfigurationInternalAccess({
  /// Information about analysis rules for the internal access analyzer. These rules determine which resources and access patterns will be analyzed. See `analysisRule` Block for Internal Access Analyzer for details.
  final pulumi.Input<AnalyzerConfigurationInternalAccessAnalysisRule?>?
  analysisRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisRule':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyzerConfigurationInternalAccessAnalysisRule,
            Map<String, dynamic>
          >(analysisRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisRule: pulumi.decodeOptionalObjectInput(
        map['analysisRule'],
        AnalyzerConfigurationInternalAccessAnalysisRule.fromMap,
      ),
    );
  }
}
