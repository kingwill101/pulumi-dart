// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryMavenConfig({
  /// The repository with this flag will allow publishing the same
  /// snapshot versions.
  final pulumi.Input<bool?>? allowSnapshotOverwrites,

  /// Version policy defines the versions that the registry will accept.
  /// Default value is `VERSION_POLICY_UNSPECIFIED`.
  /// Possible values are: `VERSION_POLICY_UNSPECIFIED`, `RELEASE`, `SNAPSHOT`.
  final pulumi.Input<String?>? versionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSnapshotOverwrites': ?allowSnapshotOverwrites,
      'versionPolicy': ?versionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSnapshotOverwrites: pulumi.decodeOptionalInput(
        map['allowSnapshotOverwrites'],
        pulumi.decodeBool,
      ),
      versionPolicy: pulumi.decodeOptionalInput(
        map['versionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
