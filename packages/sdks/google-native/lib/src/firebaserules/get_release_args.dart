// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebaserules_v1_get_release_args_doc}
/// Arguments for getRelease.
/// {@endtemplate}
/// {@macro pulumi_firebaserules_v1_get_release_args_doc}
class const GetReleaseArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> releaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'releaseId': releaseId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseId: pulumi.decodeInput(map['releaseId'], pulumi.decodeString),
    );
  }
}
