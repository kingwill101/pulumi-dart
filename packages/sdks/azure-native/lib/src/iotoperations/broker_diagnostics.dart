// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_logs.dart';
import 'metrics.dart';
import 'self_check.dart';
import 'traces.dart';

/// Broker Diagnostic Setting properties
class const BrokerDiagnostics({
  /// Diagnostic log settings for the resource.
  final pulumi.Input<DiagnosticsLogs?>? logs,

  /// The metrics settings for the resource.
  final pulumi.Input<Metrics?>? metrics,

  /// The self check properties.
  final pulumi.Input<SelfCheck?>? selfCheck,

  /// The trace properties.
  final pulumi.Input<Traces?>? traces,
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
      'selfCheck':
          ?pulumi.Input.mapOptionalInputValue<SelfCheck, Map<String, dynamic>>(
            selfCheck,
            (value) => value.toMap(),
          ),
      'traces':
          ?pulumi.Input.mapOptionalInputValue<Traces, Map<String, dynamic>>(
            traces,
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
      selfCheck: pulumi.decodeOptionalObjectInput(
        map['selfCheck'],
        SelfCheck.fromMap,
      ),
      traces: pulumi.decodeOptionalObjectInput(map['traces'], Traces.fromMap),
    );
  }
}
