import 'package:pulumi/pulumi.dart' as pulumi;

/// IPAllocationMethod - The IP address allocation method. Possible values include: 'Static', 'Dynamic'
enum IpAllocationMethodEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamic("Dynamic"),
  valueStatic("Static");

  static IpAllocationMethodEnum fromValue(String value) => switch (value) {
    "Dynamic" => .valueDynamic,
    "Static" => .valueStatic,
    _ => throw ArgumentError('Unknown IpAllocationMethodEnum value: $value'),
  };
}
