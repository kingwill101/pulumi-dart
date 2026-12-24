// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReleaseStatus({
  /// The version number of the application being deployed.
  final pulumi.Input<String?>? appVersion,

  /// The name of the chart.
  final pulumi.Input<String?>? chart,

  /// Name is the name of the release.
  final pulumi.Input<String?>? name,

  /// Namespace is the kubernetes namespace of the release.
  final pulumi.Input<String?>? namespace,

  /// Version is an int32 which represents the version of the release.
  final pulumi.Input<int?>? revision,

  /// Status of the release.
  required final pulumi.Input<String> status,

  /// A SemVer 2 conformant version string of the chart.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appVersion': ?appVersion,
      'chart': ?chart,
      'name': ?name,
      'namespace': ?namespace,
      'revision': ?revision,
      'status': status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appVersion: pulumi.decodeOptionalInput(
        map['appVersion'],
        pulumi.decodeString,
      ),
      chart: pulumi.decodeOptionalInput(map['chart'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
