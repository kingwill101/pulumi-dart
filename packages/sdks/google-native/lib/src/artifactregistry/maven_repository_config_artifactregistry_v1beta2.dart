// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maven_repository_config_version_policy_artifactregistry_v1beta2.dart';

/// MavenRepositoryConfig is maven related repository details. Provides additional configuration details for repositories of the maven format type.
class const MavenRepositoryConfigArtifactregistryV1beta2({
  /// The repository with this flag will allow publishing the same snapshot versions.
  final pulumi.Input<bool?>? allowSnapshotOverwrites,

  /// Version policy defines the versions that the registry will accept.
  final pulumi.Input<
    MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2?
  >?
  versionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSnapshotOverwrites': ?allowSnapshotOverwrites,
      'versionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2,
            String
          >(versionPolicy, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSnapshotOverwrites: pulumi.decodeOptionalInput(
        map['allowSnapshotOverwrites'],
        pulumi.decodeBool,
      ),
      versionPolicy: pulumi.decodeEnumOptionalInput(
        map['versionPolicy'],
        MavenRepositoryConfigVersionPolicyArtifactregistryV1beta2.fromValue,
      ),
    );
  }
}
