// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_job_insights_logs.dart';

class const AppSpecJobInsights({
  /// Runtime logs shipped to Insights.
  final pulumi.Input<AppSpecJobInsightsLogs?>? logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecJobInsightsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        AppSpecJobInsightsLogs.fromMap,
      ),
    );
  }
}
