import 'package:pulumi/pulumi.dart' as pulumi;

/// Predefined AMI types for EKS optimized AMIs. Can be used to select the latest EKS optimized AMI for a node group.
enum AmiType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aL2X8664("AL2_x86_64"),
  aL2X8664GPU("AL2_x86_64_GPU"),
  aL2Arm64("AL2_ARM_64"),
  aL2023X8664Standard("AL2023_x86_64_STANDARD"),
  aL2023Arm64Standard("AL2023_ARM_64_STANDARD"),
  aL2023X8664Nvidia("AL2023_x86_64_NVIDIA"),
  bottlerocketArm64("BOTTLEROCKET_ARM_64"),
  bottlerocketX8664("BOTTLEROCKET_x86_64"),
  bottlerocketArm64Nvidia("BOTTLEROCKET_ARM_64_NVIDIA"),
  bottlerocketX8664Nvidia("BOTTLEROCKET_x86_64_NVIDIA");

  static AmiType fromValue(String value) => switch (value) {
    "AL2_x86_64" => .aL2X8664,
    "AL2_x86_64_GPU" => .aL2X8664GPU,
    "AL2_ARM_64" => .aL2Arm64,
    "AL2023_x86_64_STANDARD" => .aL2023X8664Standard,
    "AL2023_ARM_64_STANDARD" => .aL2023Arm64Standard,
    "AL2023_x86_64_NVIDIA" => .aL2023X8664Nvidia,
    "BOTTLEROCKET_ARM_64" => .bottlerocketArm64,
    "BOTTLEROCKET_x86_64" => .bottlerocketX8664,
    "BOTTLEROCKET_ARM_64_NVIDIA" => .bottlerocketArm64Nvidia,
    "BOTTLEROCKET_x86_64_NVIDIA" => .bottlerocketX8664Nvidia,
    _ => throw ArgumentError('Unknown AmiType value: $value'),
  };
}
