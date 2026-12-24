import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Network Interface resource.
enum NetworkInterfaceNicType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueElastic("Elastic");

  static NetworkInterfaceNicType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Elastic" => .valueElastic,
    _ => throw ArgumentError('Unknown NetworkInterfaceNicType value: $value'),
  };
}
