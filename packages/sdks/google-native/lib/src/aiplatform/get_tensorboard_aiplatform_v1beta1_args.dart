// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_tensorboard_aiplatform_v1beta1_args_doc}
/// Arguments for getTensorboard.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_tensorboard_aiplatform_v1beta1_args_doc}
class const GetTensorboardAiplatformV1beta1Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tensorboardId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'tensorboardId': tensorboardId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tensorboardId: pulumi.decodeInput(
        map['tensorboardId'],
        pulumi.decodeString,
      ),
    );
  }
}
