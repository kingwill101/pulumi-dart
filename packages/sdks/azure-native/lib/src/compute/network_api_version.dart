import 'package:pulumi/pulumi.dart' as pulumi;

/// specifies the Microsoft.Network API version used when creating networking resources in the Network Interface Configurations
enum NetworkApiVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource20201101("2020-11-01"),
  resource20221101("2022-11-01");

  static NetworkApiVersion fromValue(String value) => switch (value) {
    "2020-11-01" => .resource20201101,
    "2022-11-01" => .resource20221101,
    _ => throw ArgumentError('Unknown NetworkApiVersion value: $value'),
  };
}
