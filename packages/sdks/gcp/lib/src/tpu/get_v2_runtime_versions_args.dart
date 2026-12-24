// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tpu_get_v2_runtime_versions_get_v2_runtime_versions_args_doc}
/// Arguments for getV2RuntimeVersions.
/// {@endtemplate}
/// {@macro pulumi_tpu_get_v2_runtime_versions_get_v2_runtime_versions_args_doc}
class const GetV2RuntimeVersionsArgs({
  /// The project to list versions for. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The zone to list versions for. If it
  /// is not provided, the provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
