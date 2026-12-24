import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to include or exclude the enums matching the regex.
enum EnterpriseCrmEventbusStatsDimensionsEnumFilterType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  defaultInclusive("DEFAULT_INCLUSIVE"),
  exclusive("EXCLUSIVE");

  static EnterpriseCrmEventbusStatsDimensionsEnumFilterType fromValue(
    String value,
  ) => switch (value) {
    "DEFAULT_INCLUSIVE" => .defaultInclusive,
    "EXCLUSIVE" => .exclusive,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusStatsDimensionsEnumFilterType value: $value',
    ),
  };
}
