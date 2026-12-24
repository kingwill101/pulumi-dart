import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU. Ex - F0, P0. It is typically a letter+number code
enum OnlineExperimentationWorkspaceSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  f0("F0"),
  s0("S0"),
  p0("P0"),
  d0("D0");

  static OnlineExperimentationWorkspaceSkuName fromValue(String value) =>
      switch (value) {
        "F0" => .f0,
        "S0" => .s0,
        "P0" => .p0,
        "D0" => .d0,
        _ => throw ArgumentError(
          'Unknown OnlineExperimentationWorkspaceSkuName value: $value',
        ),
      };
}
