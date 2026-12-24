// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_example_query_parameter.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQuery({
  /// Optional. A natural language question that a user might ask.
  final pulumi.Input<String?>? naturalLanguageQuestion,

  /// Optional. The list of query parameters.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQueryParameter
    >?
  >?
  parameters,

  /// Optional. The SQL query that should be generated to answer
  /// the natural language question.
  final pulumi.Input<String?>? sqlQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'naturalLanguageQuestion': ?naturalLanguageQuestion,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQueryParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQueryParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sqlQuery': ?sqlQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      naturalLanguageQuestion: pulumi.decodeOptionalInput(
        map['naturalLanguageQuestion'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQueryParameter
              .fromMap,
        ),
      ),
      sqlQuery: pulumi.decodeOptionalInput(
        map['sqlQuery'],
        pulumi.decodeString,
      ),
    );
  }
}
