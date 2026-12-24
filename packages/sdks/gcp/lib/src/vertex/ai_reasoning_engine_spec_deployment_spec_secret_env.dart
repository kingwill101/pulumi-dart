// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_spec_deployment_spec_secret_env_secret_ref.dart';

class const AiReasoningEngineSpecDeploymentSpecSecretEnv({
  /// The name of the environment variable. Must be a valid C
  /// identifier.
  required final pulumi.Input<String> name,

  /// Reference to a secret stored in the Cloud Secret Manager
  /// that will provide the value for this environment variable.
  /// Structure is documented below.
  required final pulumi.Input<
    AiReasoningEngineSpecDeploymentSpecSecretEnvSecretRef
  >
  secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secretRef':
          pulumi.Input.mapInputValue<
            AiReasoningEngineSpecDeploymentSpecSecretEnvSecretRef,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secretRef: pulumi.decodeObjectInput(
        map['secretRef'],
        AiReasoningEngineSpecDeploymentSpecSecretEnvSecretRef.fromMap,
      ),
    );
  }
}
