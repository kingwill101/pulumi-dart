import 'package:pulumi/pulumi.dart' as pulumi;

/// specifies the Microsoft.Network API version used when creating networking
/// resources in the Network Interface Configurations for Virtual Machine Scale Set
/// with orchestration mode 'Flexible'
enum NetworkApiVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v20201101("2020-11-01");

  static NetworkApiVersion fromValue(String value) => switch (value) {
    "2020-11-01" => .v20201101,
    _ => throw ArgumentError('Unknown NetworkApiVersion value: $value'),
  };
}
