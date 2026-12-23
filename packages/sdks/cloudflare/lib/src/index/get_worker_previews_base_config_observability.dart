// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_worker_previews_base_config_observability_agents.dart';
import 'get_worker_previews_base_config_observability_issues.dart';
import 'get_worker_previews_base_config_observability_logs.dart';
import 'get_worker_previews_base_config_observability_traces.dart';

class GetWorkerPreviewsBaseConfigObservability {
  /// Agents observability settings for the Worker.
  final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityAgents> agents;
  /// Whether observability is enabled for the Worker.
  final pulumi.Input<bool> enabled;
  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double> headSamplingRate;
  /// Real-time Issues settings for the Worker.
  final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityIssues> issues;
  /// Log settings for the Worker.
  final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityLogs> logs;
  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool> redactQueryString;
  /// Trace settings for the Worker.
  final pulumi.Input<GetWorkerPreviewsBaseConfigObservabilityTraces> traces;

  /// Creates a new [GetWorkerPreviewsBaseConfigObservability].
  /// [agents] Agents observability settings for the Worker.
  /// [enabled] Whether observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// [issues] Real-time Issues settings for the Worker.
  /// [logs] Log settings for the Worker.
  /// [redactQueryString] Whether query strings are removed from request URLs in logs and traces.
  /// [traces] Trace settings for the Worker.
  const GetWorkerPreviewsBaseConfigObservability({
    required this.agents,
    required this.enabled,
    required this.headSamplingRate,
    required this.issues,
    required this.logs,
    required this.redactQueryString,
    required this.traces,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': pulumi.Input.mapInputValue<GetWorkerPreviewsBaseConfigObservabilityAgents, Map<String, dynamic>>(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues': pulumi.Input.mapInputValue<GetWorkerPreviewsBaseConfigObservabilityIssues, Map<String, dynamic>>(issues, (value) => value.toMap()),
      'logs': pulumi.Input.mapInputValue<GetWorkerPreviewsBaseConfigObservabilityLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces': pulumi.Input.mapInputValue<GetWorkerPreviewsBaseConfigObservabilityTraces, Map<String, dynamic>>(traces, (value) => value.toMap()),
    };
  }

  factory GetWorkerPreviewsBaseConfigObservability.fromMap(Map<String, dynamic> map) {
    return GetWorkerPreviewsBaseConfigObservability(
      agents: pulumi.Input.fromValue(GetWorkerPreviewsBaseConfigObservabilityAgents.fromMap((map['agents']! as Map).cast<String, dynamic>())),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      headSamplingRate: pulumi.Input.fromValue((map['headSamplingRate'] as num).toDouble()),
      issues: pulumi.Input.fromValue(GetWorkerPreviewsBaseConfigObservabilityIssues.fromMap((map['issues']! as Map).cast<String, dynamic>())),
      logs: pulumi.Input.fromValue(GetWorkerPreviewsBaseConfigObservabilityLogs.fromMap((map['logs']! as Map).cast<String, dynamic>())),
      redactQueryString: pulumi.Input.fromValue(map['redactQueryString'] as bool),
      traces: pulumi.Input.fromValue(GetWorkerPreviewsBaseConfigObservabilityTraces.fromMap((map['traces']! as Map).cast<String, dynamic>())),
    );
  }
}
