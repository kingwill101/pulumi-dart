import 'package:pulumi/pulumi.dart' as pulumi;

/// Determine update behavior for changes to network groups referenced within the rules in this configuration.
enum AddressSpaceAggregationOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueManual("Manual");

  static AddressSpaceAggregationOption fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Manual" => .valueManual,
        _ => throw ArgumentError(
          'Unknown AddressSpaceAggregationOption value: $value',
        ),
      };
}
