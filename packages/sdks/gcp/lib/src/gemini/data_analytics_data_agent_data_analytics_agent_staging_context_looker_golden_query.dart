// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_looker_golden_query_looker_query.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQuery({
  /// Optional. The Looker Query corresponding to the natural language questions.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQueryLookerQuery?
  >?
  lookerQuery,

  /// Optional. Natural language questions that a user might ask.
  final pulumi.Input<List<String>?>? naturalLanguageQuestions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lookerQuery':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQueryLookerQuery,
            Map<String, dynamic>
          >(lookerQuery, (value) => value.toMap()),
      'naturalLanguageQuestions': ?naturalLanguageQuestions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookerQuery: pulumi.decodeOptionalObjectInput(
        map['lookerQuery'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQueryLookerQuery
            .fromMap,
      ),
      naturalLanguageQuestions: pulumi.decodeOptionalInput(
        map['naturalLanguageQuestions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
