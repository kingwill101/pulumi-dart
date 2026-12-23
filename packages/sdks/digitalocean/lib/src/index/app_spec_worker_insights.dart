// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'app_spec_worker_insights_logs.dart';

class AppSpecWorkerInsights {
  /// Runtime logs shipped to Insights.
  final pulumi.Input<AppSpecWorkerInsightsLogs?>? logs;

  /// Creates a new [AppSpecWorkerInsights].
  /// [logs] Runtime logs shipped to Insights.
  const AppSpecWorkerInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<AppSpecWorkerInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory AppSpecWorkerInsights.fromMap(Map<String, dynamic> map) {
    return AppSpecWorkerInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AppSpecWorkerInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
