// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_scripts_result_observability_agents.dart';
import 'get_workers_scripts_result_observability_issues.dart';
import 'get_workers_scripts_result_observability_logs.dart';
import 'get_workers_scripts_result_observability_traces.dart';

class const GetWorkersScriptsResultObservability({
  /// Agents observability settings for the Worker.
  required final pulumi.Input<GetWorkersScriptsResultObservabilityAgents>
  agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for incoming requests. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  required final pulumi.Input<double> headSamplingRate,

  /// Real-time Issues settings for the Worker.
  required final pulumi.Input<GetWorkersScriptsResultObservabilityIssues>
  issues,

  /// Log settings for the Worker.
  required final pulumi.Input<GetWorkersScriptsResultObservabilityLogs> logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  required final pulumi.Input<bool> redactQueryString,

  /// Trace settings for the Worker.
  required final pulumi.Input<GetWorkersScriptsResultObservabilityTraces>
  traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeObjectInput(
        map['agents'],
        GetWorkersScriptsResultObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeObjectInput(
        map['issues'],
        GetWorkersScriptsResultObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetWorkersScriptsResultObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeObjectInput(
        map['traces'],
        GetWorkersScriptsResultObservabilityTraces.fromMap,
      ),
    );
  }
}
