// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_app_spec_job_insights_logs.dart';

class GetAppSpecJobInsights {
  /// Runtime logs shipped to Insights
  final pulumi.Input<GetAppSpecJobInsightsLogs?>? logs;

  /// Creates a new [GetAppSpecJobInsights].
  /// [logs] Runtime logs shipped to Insights
  const GetAppSpecJobInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<GetAppSpecJobInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory GetAppSpecJobInsights.fromMap(Map<String, dynamic> map) {
    return GetAppSpecJobInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(GetAppSpecJobInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
