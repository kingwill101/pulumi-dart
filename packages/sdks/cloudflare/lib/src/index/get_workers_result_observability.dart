// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_workers_result_observability_agents.dart';
import 'get_workers_result_observability_issues.dart';
import 'get_workers_result_observability_logs.dart';
import 'get_workers_result_observability_traces.dart';

class GetWorkersResultObservability {
  /// Agents observability settings for the Worker.
  final pulumi.Input<GetWorkersResultObservabilityAgents> agents;
  /// Whether observability is enabled for the Worker.
  final pulumi.Input<bool> enabled;
  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double> headSamplingRate;
  /// Real-time Issues settings for the Worker.
  final pulumi.Input<GetWorkersResultObservabilityIssues> issues;
  /// Log settings for the Worker.
  final pulumi.Input<GetWorkersResultObservabilityLogs> logs;
  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool> redactQueryString;
  /// Trace settings for the Worker.
  final pulumi.Input<GetWorkersResultObservabilityTraces> traces;

  /// Creates a new [GetWorkersResultObservability].
  /// [agents] Agents observability settings for the Worker.
  /// [enabled] Whether observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// [issues] Real-time Issues settings for the Worker.
  /// [logs] Log settings for the Worker.
  /// [redactQueryString] Whether query strings are removed from request URLs in logs and traces.
  /// [traces] Trace settings for the Worker.
  const GetWorkersResultObservability({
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
      'agents': pulumi.Input.mapInputValue<GetWorkersResultObservabilityAgents, Map<String, dynamic>>(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues': pulumi.Input.mapInputValue<GetWorkersResultObservabilityIssues, Map<String, dynamic>>(issues, (value) => value.toMap()),
      'logs': pulumi.Input.mapInputValue<GetWorkersResultObservabilityLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces': pulumi.Input.mapInputValue<GetWorkersResultObservabilityTraces, Map<String, dynamic>>(traces, (value) => value.toMap()),
    };
  }

  factory GetWorkersResultObservability.fromMap(Map<String, dynamic> map) {
    return GetWorkersResultObservability(
      agents: pulumi.Input.fromValue(GetWorkersResultObservabilityAgents.fromMap((map['agents']! as Map).cast<String, dynamic>())),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      headSamplingRate: pulumi.Input.fromValue((map['headSamplingRate'] as num).toDouble()),
      issues: pulumi.Input.fromValue(GetWorkersResultObservabilityIssues.fromMap((map['issues']! as Map).cast<String, dynamic>())),
      logs: pulumi.Input.fromValue(GetWorkersResultObservabilityLogs.fromMap((map['logs']! as Map).cast<String, dynamic>())),
      redactQueryString: pulumi.Input.fromValue(map['redactQueryString'] as bool),
      traces: pulumi.Input.fromValue(GetWorkersResultObservabilityTraces.fromMap((map['traces']! as Map).cast<String, dynamic>())),
    );
  }
}
