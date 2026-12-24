// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_last_published_context_datasource_references.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContext({
  /// Output only. Data sources that are available for answering questions.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferences?
  >?
  datasourceReferences,

  /// Output only. The basic entry point for data owners creating domain
  /// knowledge for the agent.
  final pulumi.Input<String?>? systemInstruction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceReferences':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferences,
            Map<String, dynamic>
          >(datasourceReferences, (value) => value.toMap()),
      'systemInstruction': ?systemInstruction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceReferences: pulumi.decodeOptionalObjectInput(
        map['datasourceReferences'],
        DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferences
            .fromMap,
      ),
      systemInstruction: pulumi.decodeOptionalInput(
        map['systemInstruction'],
        pulumi.decodeString,
      ),
    );
  }
}
