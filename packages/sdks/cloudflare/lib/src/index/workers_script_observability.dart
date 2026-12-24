// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_observability_agents.dart';
import 'workers_script_observability_issues.dart';
import 'workers_script_observability_logs.dart';
import 'workers_script_observability_traces.dart';

class const WorkersScriptObservability({
  /// Agents observability settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityAgents?>? agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  final pulumi.Input<double?>? headSamplingRate,

  /// Real-time Issues settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityIssues?>? issues,

  /// Log settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityLogs?>? logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  final pulumi.Input<bool?>? redactQueryString,

  /// Trace settings for the Worker.
  final pulumi.Input<WorkersScriptObservabilityTraces?>? traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': ?headSamplingRate,
      'issues':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': ?redactQueryString,
      'traces':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptionalObjectInput(
        map['agents'],
        WorkersScriptObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeOptionalInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeOptionalObjectInput(
        map['issues'],
        WorkersScriptObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        WorkersScriptObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeOptionalInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeOptionalObjectInput(
        map['traces'],
        WorkersScriptObservabilityTraces.fromMap,
      ),
    );
  }
}
