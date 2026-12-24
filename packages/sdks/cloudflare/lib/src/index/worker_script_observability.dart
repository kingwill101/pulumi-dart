// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_script_observability_agents.dart';
import 'worker_script_observability_issues.dart';
import 'worker_script_observability_logs.dart';
import 'worker_script_observability_traces.dart';

class const WorkerScriptObservability({
  /// Agents observability settings for the Worker.
  final pulumi.Input<WorkerScriptObservabilityAgents?>? agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  final pulumi.Input<double?>? headSamplingRate,

  /// Real-time Issues settings for the Worker.
  final pulumi.Input<WorkerScriptObservabilityIssues?>? issues,

  /// Log settings for the Worker.
  final pulumi.Input<WorkerScriptObservabilityLogs?>? logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool?>? redactQueryString,

  /// Trace settings for the Worker.
  final pulumi.Input<WorkerScriptObservabilityTraces?>? traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': ?headSamplingRate,
      'issues':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': ?redactQueryString,
      'traces':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptionalObjectInput(
        map['agents'],
        WorkerScriptObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeOptionalInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeOptionalObjectInput(
        map['issues'],
        WorkerScriptObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        WorkerScriptObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeOptionalInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeOptionalObjectInput(
        map['traces'],
        WorkerScriptObservabilityTraces.fromMap,
      ),
    );
  }
}
