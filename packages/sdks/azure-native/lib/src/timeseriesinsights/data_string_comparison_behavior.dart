import 'package:pulumi/pulumi.dart' as pulumi;

/// The reference data set key comparison behavior can be set using this property. By default, the value is 'Ordinal' - which means case sensitive key comparison will be performed while joining reference data with events or while adding new reference data. When 'OrdinalIgnoreCase' is set, case insensitive comparison will be used.
enum DataStringComparisonBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOrdinal("Ordinal"),
  valueOrdinalIgnoreCase("OrdinalIgnoreCase");

  static DataStringComparisonBehavior fromValue(String value) =>
      switch (value) {
        "Ordinal" => .valueOrdinal,
        "OrdinalIgnoreCase" => .valueOrdinalIgnoreCase,
        _ => throw ArgumentError(
          'Unknown DataStringComparisonBehavior value: $value',
        ),
      };
}
