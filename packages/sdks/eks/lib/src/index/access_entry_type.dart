import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the new access entry. Valid values are STANDARD, FARGATE_LINUX, EC2_LINUX, and EC2_WINDOWS.
/// Defaults to STANDARD which provides the standard workflow. EC2_LINUX and EC2_WINDOWS types disallow users to input a kubernetesGroup, and prevent associating access policies.
enum AccessEntryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("STANDARD"),
  fargateLinux("FARGATE_LINUX"),
  eC2Linux("EC2_LINUX"),
  eC2Windows("EC2_WINDOWS"),
  eC2("EC2");

  static AccessEntryType fromValue(String value) => switch (value) {
    "STANDARD" => .standard,
    "FARGATE_LINUX" => .fargateLinux,
    "EC2_LINUX" => .eC2Linux,
    "EC2_WINDOWS" => .eC2Windows,
    "EC2" => .eC2,
    _ => throw ArgumentError('Unknown AccessEntryType value: $value'),
  };
}
