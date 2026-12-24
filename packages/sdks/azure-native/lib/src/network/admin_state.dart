import 'package:pulumi/pulumi.dart' as pulumi;

/// Property to indicate if the Express Route Gateway serves traffic when there are multiple Express Route Gateways in the vnet
enum AdminState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AdminState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AdminState value: $value'),
  };
}
