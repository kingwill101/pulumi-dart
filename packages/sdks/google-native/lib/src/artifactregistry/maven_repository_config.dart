// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maven_repository_config_version_policy.dart';

/// MavenRepositoryConfig is maven related repository details. Provides additional configuration details for repositories of the maven format type.
class const MavenRepositoryConfig({
  /// The repository with this flag will allow publishing the same snapshot versions.
  final pulumi.Input<bool?>? allowSnapshotOverwrites,

  /// Version policy defines the versions that the registry will accept.
  final pulumi.Input<MavenRepositoryConfigVersionPolicy?>? versionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSnapshotOverwrites': ?allowSnapshotOverwrites,
      'versionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            MavenRepositoryConfigVersionPolicy,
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
        MavenRepositoryConfigVersionPolicy.fromValue,
      ),
    );
  }
}
