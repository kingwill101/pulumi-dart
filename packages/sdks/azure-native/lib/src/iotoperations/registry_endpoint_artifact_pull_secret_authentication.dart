// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_artifact_pull_secret_settings.dart';

/// Artifact Pull Secret authentication
class const RegistryEndpointArtifactPullSecretAuthentication({
  /// Artifact Pull Secret authentication properties
  required final pulumi.Input<RegistryEndpointArtifactPullSecretSettings>
  artifactPullSecretSettings,

  /// The authentication method.
  /// Expected value is 'ArtifactPullSecret'.
  required final pulumi.Input<String> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactPullSecretSettings':
          pulumi.Input.mapInputValue<
            RegistryEndpointArtifactPullSecretSettings,
            Map<String, dynamic>
          >(artifactPullSecretSettings, (value) => value.toMap()),
      'method': method,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactPullSecretSettings: pulumi.decodeObjectInput(
        map['artifactPullSecretSettings'],
        RegistryEndpointArtifactPullSecretSettings.fromMap,
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
    );
  }
}
