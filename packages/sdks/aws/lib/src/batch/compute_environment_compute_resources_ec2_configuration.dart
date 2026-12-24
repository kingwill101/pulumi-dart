// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeEnvironmentComputeResourcesEc2Configuration({
  /// AMI ID used for instances launched in the compute environment that match the image type. This setting overrides the `imageId` argument in the `computeResources` block.
  final pulumi.Input<String?>? imageIdOverride,

  /// Kubernetes version for the compute environment. If you don't specify a value, the latest version that AWS Batch supports is used. See [Supported Kubernetes versions](https://docs.aws.amazon.com/batch/latest/userguide/supported_kubernetes_version.html) for the list of Kubernetes versions supported by AWS Batch on Amazon EKS.
  final pulumi.Input<String?>? imageKubernetesVersion,

  /// Image type to match with the instance type to select an AMI. If the `imageIdOverride` parameter isn't specified, then a recent [Amazon ECS-optimized Amazon Linux 2 AMI](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-optimized_AMI.html#al2ami) (`ECS_AL2`) is used.
  final pulumi.Input<String?>? imageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageIdOverride': ?imageIdOverride,
      'imageKubernetesVersion': ?imageKubernetesVersion,
      'imageType': ?imageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageIdOverride: pulumi.decodeOptionalInput(
        map['imageIdOverride'],
        pulumi.decodeString,
      ),
      imageKubernetesVersion: pulumi.decodeOptionalInput(
        map['imageKubernetesVersion'],
        pulumi.decodeString,
      ),
      imageType: pulumi.decodeOptionalInput(
        map['imageType'],
        pulumi.decodeString,
      ),
    );
  }
}
