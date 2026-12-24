// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_response.dart';

/// Container group diagnostic information.
class const ContainerGroupDiagnosticsResponse({
  /// Container group log analytics information.
  final pulumi.Input<LogAnalyticsResponse?>? logAnalytics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalyticsResponse,
            Map<String, dynamic>
          >(logAnalytics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalytics: pulumi.decodeOptionalObjectInput(
        map['logAnalytics'],
        LogAnalyticsResponse.fromMap,
      ),
    );
  }
}
