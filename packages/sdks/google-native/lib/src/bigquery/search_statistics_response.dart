// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_unused_reason_response.dart';

class const SearchStatisticsResponse({
  /// When index_usage_mode is UNUSED or PARTIALLY_USED, this field explains why index was not used in all or part of the search query. If index_usage_mode is FULLLY_USED, this field is not populated.
  required final pulumi.Input<List<IndexUnusedReasonResponse>>
  indexUnusedReasons,

  /// Specifies index usage mode for the query.
  required final pulumi.Input<String> indexUsageMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexUnusedReasons':
          pulumi.Input.mapInputValue<
            List<IndexUnusedReasonResponse>,
            List<Map<String, dynamic>>
          >(
            indexUnusedReasons,
            (value) =>
                pulumi.Input.encodeList<
                  IndexUnusedReasonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'indexUsageMode': indexUsageMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexUnusedReasons: pulumi.decodeInput(
        map['indexUnusedReasons'],
        (value) =>
            pulumi.decodeObjectList(value, IndexUnusedReasonResponse.fromMap),
      ),
      indexUsageMode: pulumi.decodeInput(
        map['indexUsageMode'],
        pulumi.decodeString,
      ),
    );
  }
}
