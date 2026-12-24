// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_observability_agents.dart';
import 'get_worker_observability_issues.dart';
import 'get_worker_observability_logs.dart';
import 'get_worker_observability_traces.dart';

class const GetWorkerObservability({
  /// Agents observability settings for the Worker.
  required final pulumi.Input<GetWorkerObservabilityAgents> agents,

  /// Whether observability is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for observability. From 0 to 1 (1 = 100%, 0.1 = 10%).
  required final pulumi.Input<double> headSamplingRate,

  /// Real-time Issues settings for the Worker.
  required final pulumi.Input<GetWorkerObservabilityIssues> issues,

  /// Log settings for the Worker.
  required final pulumi.Input<GetWorkerObservabilityLogs> logs,

  /// Whether query strings are removed from request URLs in logs and traces.
  required final pulumi.Input<bool> redactQueryString,

  /// Trace settings for the Worker.
  required final pulumi.Input<GetWorkerObservabilityTraces> traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          pulumi.Input.mapInputValue<
            GetWorkerObservabilityAgents,
            Map<String, dynamic>
          >(agents, (value) => value.toMap()),
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'issues':
          pulumi.Input.mapInputValue<
            GetWorkerObservabilityIssues,
            Map<String, dynamic>
          >(issues, (value) => value.toMap()),
      'logs':
          pulumi.Input.mapInputValue<
            GetWorkerObservabilityLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'redactQueryString': redactQueryString,
      'traces':
          pulumi.Input.mapInputValue<
            GetWorkerObservabilityTraces,
            Map<String, dynamic>
          >(traces, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeObjectInput(
        map['agents'],
        GetWorkerObservabilityAgents.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      issues: pulumi.decodeObjectInput(
        map['issues'],
        GetWorkerObservabilityIssues.fromMap,
      ),
      logs: pulumi.decodeObjectInput(
        map['logs'],
        GetWorkerObservabilityLogs.fromMap,
      ),
      redactQueryString: pulumi.decodeInput(
        map['redactQueryString'],
        pulumi.decodeBool,
      ),
      traces: pulumi.decodeObjectInput(
        map['traces'],
        GetWorkerObservabilityTraces.fromMap,
      ),
    );
  }
}
