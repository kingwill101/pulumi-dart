import 'package:pulumi/pulumi.dart' as pulumi;

/// How to connect to the azure services needed for running the cluster
enum AzureConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueVPN("VPN");

  static AzureConnectionType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "VPN" => .valueVPN,
    _ => throw ArgumentError('Unknown AzureConnectionType value: $value'),
  };
}
