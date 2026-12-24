import 'package:pulumi/pulumi.dart' as pulumi;

/// Reserved instance.
enum AzureReservedInstance(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueRI1Year("RI1Year"),
  valueRI3Year("RI3Year");

  static AzureReservedInstance fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "RI1Year" => .valueRI1Year,
    "RI3Year" => .valueRI3Year,
    _ => throw ArgumentError('Unknown AzureReservedInstance value: $value'),
  };
}
