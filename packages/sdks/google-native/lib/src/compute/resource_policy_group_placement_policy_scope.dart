import 'package:pulumi/pulumi.dart' as pulumi;

/// Scope specifies the availability domain to which the VMs should be spread.
enum ResourcePolicyGroupPlacementPolicyScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  host("HOST"),
  unspecifiedScope("UNSPECIFIED_SCOPE");

  static ResourcePolicyGroupPlacementPolicyScope fromValue(String value) =>
      switch (value) {
        "HOST" => .host,
        "UNSPECIFIED_SCOPE" => .unspecifiedScope,
        _ => throw ArgumentError(
          'Unknown ResourcePolicyGroupPlacementPolicyScope value: $value',
        ),
      };
}
