// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_logs_response.dart';
import 'metrics_response.dart';
import 'self_check_response.dart';
import 'traces_response.dart';

/// Broker Diagnostic Setting properties
class const BrokerDiagnosticsResponse({
  /// Diagnostic log settings for the resource.
  final pulumi.Input<DiagnosticsLogsResponse?>? logs,

  /// The metrics settings for the resource.
  final pulumi.Input<MetricsResponse?>? metrics,

  /// The self check properties.
  final pulumi.Input<SelfCheckResponse?>? selfCheck,

  /// The trace properties.
  final pulumi.Input<TracesResponse?>? traces,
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
      'selfCheck':
          ?pulumi.Input.mapOptionalInputValue<
            SelfCheckResponse,
            Map<String, dynamic>
          >(selfCheck, (value) => value.toMap()),
      'traces':
          ?pulumi.Input.mapOptionalInputValue<
            TracesResponse,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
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
      selfCheck: pulumi.decodeOptionalObjectInput(
        map['selfCheck'],
        SelfCheckResponse.fromMap,
      ),
      traces: pulumi.decodeOptionalObjectInput(
        map['traces'],
        TracesResponse.fromMap,
      ),
    );
  }
}
