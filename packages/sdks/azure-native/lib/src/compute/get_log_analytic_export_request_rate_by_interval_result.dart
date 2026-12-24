// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_output_response.dart';

/// Result data returned by getLogAnalyticExportRequestRateByInterval.
class const GetLogAnalyticExportRequestRateByIntervalResult({
  /// LogAnalyticsOutput
  final LogAnalyticsOutputResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        LogAnalyticsOutputResponse.fromMap,
      ),
    );
  }
}
