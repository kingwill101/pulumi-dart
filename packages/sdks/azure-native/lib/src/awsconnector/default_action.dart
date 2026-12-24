import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DefaultAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLOW("ALLOW"),
  dENY("DENY");

  static DefaultAction fromValue(String value) => switch (value) {
    "ALLOW" => .aLLOW,
    "DENY" => .dENY,
    _ => throw ArgumentError('Unknown DefaultAction value: $value'),
  };
}
