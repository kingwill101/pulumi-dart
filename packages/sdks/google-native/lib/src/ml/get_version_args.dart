// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ml_v1_get_version_args_doc}
/// Arguments for getVersion.
/// {@endtemplate}
/// {@macro pulumi_ml_v1_get_version_args_doc}
class const GetVersionArgs({
  required final pulumi.Input<String> modelId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelId': modelId,
      'project': ?project,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
