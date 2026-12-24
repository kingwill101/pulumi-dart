// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quota_report_response.dart';

/// Result data returned by listCapacityPoolVolumeQuotaReport.
class const ListCapacityPoolVolumeQuotaReportResult({
  /// URL to get the next set of results.
  final String? nextLink,

  /// List of volume quota report records
  final List<QuotaReportResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<QuotaReportResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, QuotaReportResponse.fromMap),
      ),
    );
  }
}
