import 'package:pulumi/pulumi.dart' as pulumi;

/// The API type
enum ApiType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueRest("Rest"),
  valueSoap("Soap");

  static ApiType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Rest" => .valueRest,
    "Soap" => .valueSoap,
    _ => throw ArgumentError('Unknown ApiType value: $value'),
  };
}
