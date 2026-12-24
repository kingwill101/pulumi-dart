// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryMavenConfig({
  /// The repository with this flag will allow publishing the same
  /// snapshot versions.
  required final pulumi.Input<bool> allowSnapshotOverwrites,

  /// Version policy defines the versions that the registry will accept. Default value: "VERSION_POLICY_UNSPECIFIED" Possible values: ["VERSION_POLICY_UNSPECIFIED", "RELEASE", "SNAPSHOT"]
  required final pulumi.Input<String> versionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSnapshotOverwrites': allowSnapshotOverwrites,
      'versionPolicy': versionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSnapshotOverwrites: pulumi.decodeInput(
        map['allowSnapshotOverwrites'],
        pulumi.decodeBool,
      ),
      versionPolicy: pulumi.decodeInput(
        map['versionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
