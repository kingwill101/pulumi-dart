// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_logs_response.dart';
import 'metrics_response.dart';

/// DataflowProfile Diagnostics properties
class const ProfileDiagnosticsResponse({
  /// Diagnostic log settings for the resource.
  final pulumi.Input<DiagnosticsLogsResponse?>? logs,

  /// The metrics settings for the resource.
  final pulumi.Input<MetricsResponse?>? metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsLogsResponse,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsResponse,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        DiagnosticsLogsResponse.fromMap,
      ),
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        MetricsResponse.fromMap,
      ),
    );
  }
}
