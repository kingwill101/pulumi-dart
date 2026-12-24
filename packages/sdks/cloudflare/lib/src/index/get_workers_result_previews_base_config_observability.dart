// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_result_previews_base_config_observability_agents.dart';
import 'get_workers_result_previews_base_config_observability_issues.dart';
import 'get_workers_result_previews_base_config_observability_logs.dart';
import 'get_workers_result_previews_base_config_observability_traces.dart';

class const GetWorkersResultPreviewsBaseConfigObservability({
  /// Agents observability settings for the Worker.
  required final pulumi.Input<
    GetWorkersResultPreviewsBaseConfigObservabilityAgents
  >
  agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  required final pulumi.Input<double> headSamplingRate,

  /// Real-time Issues settings for the Worker.
  required final pulumi.Input<
    GetWorkersResultPreviewsBaseConfigObservabilityIssues
  >
  issues,

  /// Log settings for the Worker.
  required final pulumi.Input<
    GetWorkersResultPreviewsBaseConfigObservabilityLogs
  >
  logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  required final pulumi.Input<bool> redactQueryString,

  /// Trace settings for the Worker.
  required final pulumi.Input<
    GetWorkersResultPreviewsBaseConfigObservabilityTraces
  >
  traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeObjectInput(
        map['agents'],
        GetWorkersResultPreviewsBaseConfigObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeObjectInput(
        map['issues'],
        GetWorkersResultPreviewsBaseConfigObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetWorkersResultPreviewsBaseConfigObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeObjectInput(
        map['traces'],
        GetWorkersResultPreviewsBaseConfigObservabilityTraces.fromMap,
      ),
    );
  }
}
