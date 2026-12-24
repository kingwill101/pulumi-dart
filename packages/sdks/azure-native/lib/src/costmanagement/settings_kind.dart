import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the kind of settings.
enum SettingsKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTaginheritance("taginheritance");

  static SettingsKind fromValue(String value) => switch (value) {
    "taginheritance" => .valueTaginheritance,
    _ => throw ArgumentError('Unknown SettingsKind value: $value'),
  };
}
