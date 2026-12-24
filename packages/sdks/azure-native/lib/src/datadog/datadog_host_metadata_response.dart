// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datadog_install_method_response.dart';
import 'datadog_logs_agent_response.dart';

class const DatadogHostMetadataResponse({
  /// The agent version.
  final pulumi.Input<String?>? agentVersion,
  final pulumi.Input<DatadogInstallMethodResponse?>? installMethod,
  final pulumi.Input<DatadogLogsAgentResponse?>? logsAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'installMethod':
          ?pulumi.Input.mapOptionalInputValue<
            DatadogInstallMethodResponse,
            Map<String, dynamic>
          >(installMethod, (value) => value.toMap()),
      'logsAgent':
          ?pulumi.Input.mapOptionalInputValue<
            DatadogLogsAgentResponse,
            Map<String, dynamic>
          >(logsAgent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      installMethod: pulumi.decodeOptionalObjectInput(
        map['installMethod'],
        DatadogInstallMethodResponse.fromMap,
      ),
      logsAgent: pulumi.decodeOptionalObjectInput(
        map['logsAgent'],
        DatadogLogsAgentResponse.fromMap,
      ),
    );
  }
}
