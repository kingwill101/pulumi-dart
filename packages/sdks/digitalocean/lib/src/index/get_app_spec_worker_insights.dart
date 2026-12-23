// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_app_spec_worker_insights_logs.dart';

class GetAppSpecWorkerInsights {
  /// Runtime logs shipped to Insights
  final pulumi.Input<GetAppSpecWorkerInsightsLogs?>? logs;

  /// Creates a new [GetAppSpecWorkerInsights].
  /// [logs] Runtime logs shipped to Insights
  const GetAppSpecWorkerInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<GetAppSpecWorkerInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory GetAppSpecWorkerInsights.fromMap(Map<String, dynamic> map) {
    return GetAppSpecWorkerInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(GetAppSpecWorkerInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
