import 'package:pulumi/pulumi.dart' as pulumi;

/// Style of terminal font.
enum FontStyle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueMonospace("Monospace"),
  valueCourier("Courier");

  static FontStyle fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Monospace" => .valueMonospace,
    "Courier" => .valueCourier,
    _ => throw ArgumentError('Unknown FontStyle value: $value'),
  };
}
