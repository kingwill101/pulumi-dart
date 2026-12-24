import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets correlation protocol to use for Application Insights diagnostics.
enum HttpCorrelationProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueLegacy("Legacy"),
  valueW3C("W3C");

  static HttpCorrelationProtocol fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Legacy" => .valueLegacy,
    "W3C" => .valueW3C,
    _ => throw ArgumentError('Unknown HttpCorrelationProtocol value: $value'),
  };
}
