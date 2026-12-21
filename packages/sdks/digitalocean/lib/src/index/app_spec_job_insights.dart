// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'app_spec_job_insights_logs.dart';

class AppSpecJobInsights {
  /// Runtime logs shipped to Insights.
  final pulumi.Input<AppSpecJobInsightsLogs?>? logs;

  /// Creates a new [AppSpecJobInsights].
  /// [logs] Runtime logs shipped to Insights.
  const AppSpecJobInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<AppSpecJobInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory AppSpecJobInsights.fromMap(Map<String, dynamic> map) {
    return AppSpecJobInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AppSpecJobInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
