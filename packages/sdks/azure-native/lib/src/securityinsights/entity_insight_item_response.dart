// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_insight_item_response_query_time_interval.dart';
import 'insights_table_result_response.dart';

/// Entity insight Item.
class const EntityInsightItemResponse({
  /// Query results for table insights query.
  final pulumi.Input<List<InsightsTableResultResponse>?>? chartQueryResults,

  /// The query id of the insight
  final pulumi.Input<String?>? queryId,

  /// The Time interval that the query actually executed on.
  final pulumi.Input<EntityInsightItemResponseQueryTimeInterval?>?
  queryTimeInterval,

  /// Query results for table insights query.
  final pulumi.Input<InsightsTableResultResponse?>? tableQueryResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartQueryResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightsTableResultResponse>,
            List<Map<String, dynamic>>
          >(
            chartQueryResults,
            (value) =>
                pulumi.Input.encodeList<
                  InsightsTableResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryId': ?queryId,
      'queryTimeInterval':
          ?pulumi.Input.mapOptionalInputValue<
            EntityInsightItemResponseQueryTimeInterval,
            Map<String, dynamic>
          >(queryTimeInterval, (value) => value.toMap()),
      'tableQueryResults':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsTableResultResponse,
            Map<String, dynamic>
          >(tableQueryResults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartQueryResults: pulumi.decodeOptionalInput(
        map['chartQueryResults'],
        (value) =>
            pulumi.decodeObjectList(value, InsightsTableResultResponse.fromMap),
      ),
      queryId: pulumi.decodeOptionalInput(map['queryId'], pulumi.decodeString),
      queryTimeInterval: pulumi.decodeOptionalObjectInput(
        map['queryTimeInterval'],
        EntityInsightItemResponseQueryTimeInterval.fromMap,
      ),
      tableQueryResults: pulumi.decodeOptionalObjectInput(
        map['tableQueryResults'],
        InsightsTableResultResponse.fromMap,
      ),
    );
  }
}
