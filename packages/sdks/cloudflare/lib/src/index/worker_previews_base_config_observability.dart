// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_previews_base_config_observability_agents.dart';
import 'worker_previews_base_config_observability_issues.dart';
import 'worker_previews_base_config_observability_logs.dart';
import 'worker_previews_base_config_observability_traces.dart';

class const WorkerPreviewsBaseConfigObservability({
  /// Agents observability settings for the Worker.
  final pulumi.Input<WorkerPreviewsBaseConfigObservabilityAgents?>? agents,

  /// Whether observability is enabled for the Worker.
  final pulumi.Input<bool?>? enabled,

  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double?>? headSamplingRate,

  /// Real-time Issues settings for the Worker.
  final pulumi.Input<WorkerPreviewsBaseConfigObservabilityIssues?>? issues,

  /// Log settings for the Worker.
  final pulumi.Input<WorkerPreviewsBaseConfigObservabilityLogs?>? logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool?>? redactQueryString,

  /// Trace settings for the Worker.
  final pulumi.Input<WorkerPreviewsBaseConfigObservabilityTraces?>? traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': ?enabled,
      'headSamplingRate': ?headSamplingRate,
      'issues':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': ?redactQueryString,
      'traces':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptionalObjectInput(
        map['agents'],
        WorkerPreviewsBaseConfigObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeOptionalInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeOptionalObjectInput(
        map['issues'],
        WorkerPreviewsBaseConfigObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        WorkerPreviewsBaseConfigObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeOptionalInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeOptionalObjectInput(
        map['traces'],
        WorkerPreviewsBaseConfigObservabilityTraces.fromMap,
      ),
    );
  }
}
