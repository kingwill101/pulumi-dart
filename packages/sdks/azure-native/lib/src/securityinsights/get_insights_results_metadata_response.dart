// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_insights_error_kind_response.dart';

/// Get Insights result metadata.
class const GetInsightsResultsMetadataResponse({
  /// information about the failed queries
  final pulumi.Input<List<GetInsightsErrorKindResponse>?>? errors,

  /// the total items found for the insights request
  required final pulumi.Input<int> totalCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetInsightsErrorKindResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  GetInsightsErrorKindResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalCount': totalCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsErrorKindResponse.fromMap,
        ),
      ),
      totalCount: pulumi.decodeInput(map['totalCount'], pulumi.decodeInt),
    );
  }
}
