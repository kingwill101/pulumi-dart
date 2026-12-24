import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the name of the setting to which the content applies. Possible values are: FirstLogonCommands and AutoLogon.
enum SettingNames(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutoLogon("AutoLogon"),
  valueFirstLogonCommands("FirstLogonCommands");

  static SettingNames fromValue(String value) => switch (value) {
    "AutoLogon" => .valueAutoLogon,
    "FirstLogonCommands" => .valueFirstLogonCommands,
    _ => throw ArgumentError('Unknown SettingNames value: $value'),
  };
}
