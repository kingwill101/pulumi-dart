// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_artifact_container_configuration.dart';

class const AgentcoreHarnessEnvironmentArtifact({
  /// Container configuration. See `containerConfiguration` Block below.
  final pulumi.Input<
    AgentcoreHarnessEnvironmentArtifactContainerConfiguration?
  >?
  containerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessEnvironmentArtifactContainerConfiguration,
            Map<String, dynamic>
          >(containerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerConfiguration: pulumi.decodeOptionalObjectInput(
        map['containerConfiguration'],
        AgentcoreHarnessEnvironmentArtifactContainerConfiguration.fromMap,
      ),
    );
  }
}
