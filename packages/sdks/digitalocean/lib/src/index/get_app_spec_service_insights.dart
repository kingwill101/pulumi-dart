// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_app_spec_service_insights_logs.dart';

class GetAppSpecServiceInsights {
  /// Runtime logs shipped to Insights
  final pulumi.Input<GetAppSpecServiceInsightsLogs?>? logs;

  /// Creates a new [GetAppSpecServiceInsights].
  /// [logs] Runtime logs shipped to Insights
  const GetAppSpecServiceInsights({
    this.logs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?pulumi.Input.mapOptionalInputValue<GetAppSpecServiceInsightsLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
    };
  }

  factory GetAppSpecServiceInsights.fromMap(Map<String, dynamic> map) {
    return GetAppSpecServiceInsights(
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(GetAppSpecServiceInsightsLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
