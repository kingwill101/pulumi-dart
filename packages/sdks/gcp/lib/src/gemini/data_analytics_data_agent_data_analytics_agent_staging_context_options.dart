// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_options_analysis.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_options_datasource.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptions({
  /// Optional. Options for analysis.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsAnalysis?
  >?
  analysis,

  /// Optional. Options for datasource configuration.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsDatasource?
  >?
  datasource,

  /// Optional. The model to use for the agent loop.
  final pulumi.Input<String?>? model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysis':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsAnalysis,
            Map<String, dynamic>
          >(analysis, (value) => value.toMap()),
      'datasource':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsDatasource,
            Map<String, dynamic>
          >(datasource, (value) => value.toMap()),
      'model': ?model,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysis: pulumi.decodeOptionalObjectInput(
        map['analysis'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsAnalysis
            .fromMap,
      ),
      datasource: pulumi.decodeOptionalObjectInput(
        map['datasource'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptionsDatasource
            .fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
    );
  }
}
