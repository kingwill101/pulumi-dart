import 'package:pulumi/pulumi.dart' as pulumi;

/// Must have a value of NO_NAT. Protocol forwarding delivers packets while preserving the destination IP address of the forwarding rule referencing the target instance.
enum TargetInstanceNatPolicyComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noNat("NO_NAT");

  static TargetInstanceNatPolicyComputeBeta fromValue(String value) =>
      switch (value) {
        "NO_NAT" => .noNat,
        _ => throw ArgumentError(
          'Unknown TargetInstanceNatPolicyComputeBeta value: $value',
        ),
      };
}
