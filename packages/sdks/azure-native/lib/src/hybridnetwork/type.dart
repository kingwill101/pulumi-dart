import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource element template type.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueArmResourceDefinition("ArmResourceDefinition"),
  valueNetworkFunctionDefinition("NetworkFunctionDefinition");

  static Type fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "ArmResourceDefinition" => .valueArmResourceDefinition,
    "NetworkFunctionDefinition" => .valueNetworkFunctionDefinition,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
