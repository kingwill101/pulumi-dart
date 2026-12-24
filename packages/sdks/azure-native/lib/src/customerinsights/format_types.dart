import 'package:pulumi/pulumi.dart' as pulumi;

/// The type mapping format.
enum FormatTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTextFormat("TextFormat");

  static FormatTypes fromValue(String value) => switch (value) {
    "TextFormat" => .valueTextFormat,
    _ => throw ArgumentError('Unknown FormatTypes value: $value'),
  };
}
