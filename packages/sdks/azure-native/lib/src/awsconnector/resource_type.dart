import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eC2Instance("EC2Instance"),
  managedInstance("ManagedInstance");

  static ResourceType fromValue(String value) => switch (value) {
    "EC2Instance" => .eC2Instance,
    "ManagedInstance" => .managedInstance,
    _ => throw ArgumentError('Unknown ResourceType value: $value'),
  };
}
