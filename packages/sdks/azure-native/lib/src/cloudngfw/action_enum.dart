import 'package:pulumi/pulumi.dart' as pulumi;

/// rule action
enum ActionEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDenySilent("DenySilent"),
  valueDenyResetServer("DenyResetServer"),
  valueDenyResetBoth("DenyResetBoth");

  static ActionEnum fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "DenySilent" => .valueDenySilent,
    "DenyResetServer" => .valueDenyResetServer,
    "DenyResetBoth" => .valueDenyResetBoth,
    _ => throw ArgumentError('Unknown ActionEnum value: $value'),
  };
}
