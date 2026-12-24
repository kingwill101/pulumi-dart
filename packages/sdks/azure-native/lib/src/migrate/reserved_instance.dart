import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure reserved instance.
enum ReservedInstance(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueRI1Year("RI1Year"),
  valueRI3Year("RI3Year");

  static ReservedInstance fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "RI1Year" => .valueRI1Year,
    "RI3Year" => .valueRI3Year,
    _ => throw ArgumentError('Unknown ReservedInstance value: $value'),
  };
}
