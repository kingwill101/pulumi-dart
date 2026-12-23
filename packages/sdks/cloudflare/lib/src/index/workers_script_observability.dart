// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'workers_script_observability_agents.dart';
import 'workers_script_observability_issues.dart';
import 'workers_script_observability_logs.dart';
import 'workers_script_observability_traces.dart';

class WorkersScriptObservability {
  /// Agents observability settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityAgents?>? agents;
  /// Whether observability is enabled for the Worker.
  final pulumi.Input<bool> enabled;
  /// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  final pulumi.Input<double?>? headSamplingRate;
  /// Real-time Issues settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityIssues?>? issues;
  /// Log settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityLogs?>? logs;
  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool?>? redactQueryString;
  /// Trace settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityTraces?>? traces;

  /// Creates a new [WorkersScriptObservability].
  /// [agents] Agents observability settings for the Worker.
  /// [enabled] Whether observability is enabled for the Worker.
  /// [headSamplingRate] The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  /// [issues] Real-time Issues settings for the Worker.
  /// [logs] Log settings for the Worker.
  /// [redactQueryString] Whether query strings are removed from request URLs in logs and traces.
  /// [traces] Trace settings for the Worker.
  const WorkersScriptObservability({
    this.agents,
    required this.enabled,
    this.headSamplingRate,
    this.issues,
    this.logs,
    this.redactQueryString,
    this.traces,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': ?pulumi.Input.mapOptionalInputValue<WorkersScriptObservabilityAgents, Map<String, dynamic>>(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': ?headSamplingRate,
      'issues': ?pulumi.Input.mapOptionalInputValue<WorkersScriptObservabilityIssues, Map<String, dynamic>>(issues, (value) => value.toMap()),
      'logs': ?pulumi.Input.mapOptionalInputValue<WorkersScriptObservabilityLogs, Map<String, dynamic>>(logs, (value) => value.toMap()),
      'redactQueryString': ?redactQueryString,
      'traces': ?pulumi.Input.mapOptionalInputValue<WorkersScriptObservabilityTraces, Map<String, dynamic>>(traces, (value) => value.toMap()),
    };
  }

  factory WorkersScriptObservability.fromMap(Map<String, dynamic> map) {
    return WorkersScriptObservability(
      agents: (() { final guardedValue = map['agents']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkersScriptObservabilityAgents.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      headSamplingRate: (() { final guardedValue = map['headSamplingRate']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
      issues: (() { final guardedValue = map['issues']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkersScriptObservabilityIssues.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      logs: (() { final guardedValue = map['logs']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkersScriptObservabilityLogs.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      redactQueryString: (() { final guardedValue = map['redactQueryString']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      traces: (() { final guardedValue = map['traces']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WorkersScriptObservabilityTraces.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
