import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes if results should be in ascending/descending order
enum FirewallPolicyIDPSQuerySortOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAscending("Ascending"),
  valueDescending("Descending");

  static FirewallPolicyIDPSQuerySortOrder fromValue(String value) =>
      switch (value) {
        "Ascending" => .valueAscending,
        "Descending" => .valueDescending,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyIDPSQuerySortOrder value: $value',
        ),
      };
}
