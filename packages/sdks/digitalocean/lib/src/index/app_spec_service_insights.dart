// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'app_spec_service_insights_logs.dart';

class AppSpecServiceInsights {
  /// Runtime logs shipped to Insights.
  final pulumi.Input<AppSpecServiceInsightsLogs?>? logs;

  /// Creates a new [AppSpecServiceInsights].
  /// [logs] Runtime logs shipped to Insights.
  const AppSpecServiceInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<AppSpecServiceInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory AppSpecServiceInsights.fromMap(Map<String, dynamic> map) {
    return AppSpecServiceInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AppSpecServiceInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
