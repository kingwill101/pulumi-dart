// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisCustomCheckTaskContainer({
  /// Optional. Args is the container arguments to use. This overrides the default arguments defined in the container image.
  final pulumi.Input<List<String>?>? args,

  /// Optional. Command is the container entrypoint to use. This overrides the default entrypoint defined in the container image.
  final pulumi.Input<List<String>?>? commands,

  /// Optional. Environment variables that are set in the container.
  final pulumi.Input<Map<String, String>?>? env,

  /// Required. Image is the container image to use.
  required final pulumi.Input<String> image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'env': ?env,
      'image': image,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
    );
  }
}
