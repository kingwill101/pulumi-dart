// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_agent_runtime_artifact_code_configuration_code.dart';

class const AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfiguration({
  /// Configuration block for the source code location and configuration details. See `code` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCode?
  >?
  code,

  /// Array specifying the entry point for code execution, indicating the function or method to invoke when the code runs. The array must contain 1 or 2 elements. Examples: `["main.py"]`, `["opentelemetry-instrument", "main.py"]`.
  required final pulumi.Input<List<String>> entryPoints,

  /// Runtime environment used to execute the code. Valid values: `PYTHON_3_10`, `PYTHON_3_11`, `PYTHON_3_12`, `PYTHON_3_13`, `PYTHON_3_14`, `NODE_22`.
  required final pulumi.Input<String> runtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCode,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
      'entryPoints': entryPoints,
      'runtime': runtime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCode.fromMap,
      ),
      entryPoints: pulumi.decodeInput(
        map['entryPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
    );
  }
}
