import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of EKS optimized Operating System to use for node groups.
///
/// See for more details:
/// https://docs.aws.amazon.com/eks/latest/userguide/eks-optimized-amis.html
enum OperatingSystem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aL2("AL2"),
  aL2023("AL2023"),
  bottlerocket("Bottlerocket"),
  rECOMMENDED("AL2023");

  static OperatingSystem fromValue(String value) => switch (value) {
    "AL2" => .aL2,
    "AL2023" => .aL2023,
    "Bottlerocket" => .bottlerocket,
    _ => throw ArgumentError('Unknown OperatingSystem value: $value'),
  };
}
