import 'package:pulumi/pulumi.dart' as pulumi;

/// vnet or vwan, cannot be updated
enum NetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVNET("VNET"),
  valueVWAN("VWAN");

  static NetworkType fromValue(String value) => switch (value) {
    "VNET" => .valueVNET,
    "VWAN" => .valueVWAN,
    _ => throw ArgumentError('Unknown NetworkType value: $value'),
  };
}
