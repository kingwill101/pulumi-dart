// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_state_get_local_reference_args_doc}
/// Arguments for getLocalReference.
/// {@endtemplate}
/// {@macro pulumi_state_get_local_reference_args_doc}
class const GetLocalReferenceArgs({
  /// The path to the tfstate file. This defaults to "terraform.tfstate" relative to the root module by default.
  final pulumi.Input<String?>? path,

  /// The path to non-default workspaces.
  final pulumi.Input<String?>? workspaceDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'workspaceDir': ?workspaceDir};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      workspaceDir: pulumi.decodeOptionalInput(
        map['workspaceDir'],
        pulumi.decodeString,
      ),
    );
  }
}
