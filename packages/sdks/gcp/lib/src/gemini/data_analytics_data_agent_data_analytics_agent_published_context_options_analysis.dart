// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_options_analysis_python.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptionsAnalysis({
  /// Optional. Options for Python analysis.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptionsAnalysisPython?
  >?
  python,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'python':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptionsAnalysisPython,
            Map<String, dynamic>
          >(python, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      python: pulumi.decodeOptionalObjectInput(
        map['python'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptionsAnalysisPython
            .fromMap,
      ),
    );
  }
}
