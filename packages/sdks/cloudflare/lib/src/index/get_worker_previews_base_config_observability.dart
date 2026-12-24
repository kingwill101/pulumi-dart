// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_previews_base_config_observability_agents.dart';
import 'get_worker_previews_base_config_observability_issues.dart';
import 'get_worker_previews_base_config_observability_logs.dart';
import 'get_worker_previews_base_config_observability_traces.dart';

class const GetWorkerPreviewsBaseConfigObservability({
  /// Agents observability settings for the Worker.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityAgents>
  agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  required final pulumi.Input<double> headSamplingRate,

  /// Real-time Issues settings for the Worker.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityIssues>
  issues,

  /// Log settings for the Worker.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityLogs>
  logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  required final pulumi.Input<bool> redactQueryString,

  /// Trace settings for the Worker.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityTraces>
  traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeObjectInput(
        map['agents'],
        GetWorkerPreviewsBaseConfigObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeObjectInput(
        map['issues'],
        GetWorkerPreviewsBaseConfigObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetWorkerPreviewsBaseConfigObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeObjectInput(
        map['traces'],
        GetWorkerPreviewsBaseConfigObservabilityTraces.fromMap,
      ),
    );
  }
}
