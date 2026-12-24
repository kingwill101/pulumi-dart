import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter determining whether NVA in spoke vnet is bypassed for traffic with destination in spoke.
enum VnetLocalRouteOverrideCriteria(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueContains("Contains"),
  valueEqual("Equal");

  static VnetLocalRouteOverrideCriteria fromValue(String value) =>
      switch (value) {
        "Contains" => .valueContains,
        "Equal" => .valueEqual,
        _ => throw ArgumentError(
          'Unknown VnetLocalRouteOverrideCriteria value: $value',
        ),
      };
}
