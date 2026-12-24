import 'package:pulumi/pulumi.dart' as pulumi;

/// Group connectivity type.
enum GroupConnectivity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDirectlyConnected("DirectlyConnected");

  static GroupConnectivity fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "DirectlyConnected" => .valueDirectlyConnected,
    _ => throw ArgumentError('Unknown GroupConnectivity value: $value'),
  };
}
