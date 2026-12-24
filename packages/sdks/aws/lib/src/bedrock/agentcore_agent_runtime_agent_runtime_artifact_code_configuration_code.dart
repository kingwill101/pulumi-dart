// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_agent_runtime_artifact_code_configuration_code_s3.dart';

class const AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCode({
  /// Configuration block for the Amazon S3 object that contains the source code for the agent runtime. See `s3` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCodeS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCodeS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCodeS3
            .fromMap,
      ),
    );
  }
}
