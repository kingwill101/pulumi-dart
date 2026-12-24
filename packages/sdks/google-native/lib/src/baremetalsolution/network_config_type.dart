import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this network, either Client or Private.
enum NetworkConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  client("CLIENT"),
  private("PRIVATE");

  static NetworkConfigType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "CLIENT" => .client,
    "PRIVATE" => .private,
    _ => throw ArgumentError('Unknown NetworkConfigType value: $value'),
  };
}
