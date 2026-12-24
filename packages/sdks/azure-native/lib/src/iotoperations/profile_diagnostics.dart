// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_logs.dart';
import 'metrics.dart';

/// DataflowProfile Diagnostics properties
class const ProfileDiagnostics({
  /// Diagnostic log settings for the resource.
  final pulumi.Input<DiagnosticsLogs?>? logs,

  /// The metrics settings for the resource.
  final pulumi.Input<Metrics?>? metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<Metrics, Map<String, dynamic>>(
            metrics,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        DiagnosticsLogs.fromMap,
      ),
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        Metrics.fromMap,
      ),
    );
  }
}
