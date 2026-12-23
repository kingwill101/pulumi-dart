// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'worker_observability_agents.dart';
import 'worker_observability_issues.dart';
import 'worker_observability_logs.dart';
import 'worker_observability_traces.dart';

class WorkerObservability {
  /// Agents observability settings for the Worker.
  final pulumi.Input<WorkerObservabilityAgents?>? agents;
  /// Whether observability is enabled for the Worker.
  final pulumi.Input<bool?>? enabled;
  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double?>? headSamplingRate;
  /// Real-time Issues settings for the Worker.
  final pulumi.Input<WorkerObservabilityIssues?>? issues;
  /// Log settings for the Worker.
  final pulumi.Input<WorkerObservabilityLogs?>? logs;
  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool?>? redactQueryString;
  /// Trace settings for the Worker.
  final pulumi.Input<WorkerObservabilityTraces?>? traces;

  /// Creates a new [WorkerObservability].
  /// [agents] Agents observability settings for the Worker.
  /// [enabled] Whether observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  /// [issues] Real-time Issues settings for the Worker.
  /// [logs] Log settings for the Worker.
  /// [redactQueryString] Whether query strings are removed from request URLs in logs and traces.
  /// [traces] Trace settings for the Worker.
  const WorkerObservability({
    this.agents,
    this.enabled,
    this.headSamplingRate,
    this.issues,
    this.logs,
    this.redactQueryString,
    this.traces,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': ?pulumi.Input.mapOptionalInputValue<WorkerObservabilityAgents, Map<String, dynamic>>(agents, (value) => value.toMap()),
      'enabled': ?enabled,
      'headSamplingRate': ?headSamplingRate,
      'issues': ?pulumi.Input.mapOptionalInputValue<WorkerObservabilityIssues, Map<String, dynamic>>(issues, (value) => value.toMap()),
      'logs': ?pulumi.Input.mapOptionalInputValue<WorkerObservabilityLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
      'redactQueryString': ?redactQueryString,
      'traces': ?pulumi.Input.mapOptionalInputValue<WorkerObservabilityTraces, Map<String, dynamic>>(traces, (value) => value.toMap()),
    };
  }

  factory WorkerObservability.fromMap(Map<String, dynamic> map) {
    return WorkerObservability(
      agents: (() { final guardedValue = map['agents']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkerObservabilityAgents.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      headSamplingRate: (() { final guardedValue = map['headSamplingRate']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
      issues: (() { final guardedValue = map['issues']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkerObservabilityIssues.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkerObservabilityLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      redactQueryString: (() { final guardedValue = map['redactQueryString']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      traces: (() { final guardedValue = map['traces']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkerObservabilityTraces.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
