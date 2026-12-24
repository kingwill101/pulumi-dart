// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notebooks_v1_get_runtime_args_doc}
/// Arguments for getRuntime.
/// {@endtemplate}
/// {@macro pulumi_notebooks_v1_get_runtime_args_doc}
class const GetRuntimeArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> runtimeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'runtimeId': runtimeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runtimeId: pulumi.decodeInput(map['runtimeId'], pulumi.decodeString),
    );
  }
}
