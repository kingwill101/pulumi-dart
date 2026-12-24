import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the name of the setting to which the content applies. Possible values
/// are: FirstLogonCommands and AutoLogon.
enum SettingNames(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoLogon("AutoLogon"),
  firstLogonCommands("FirstLogonCommands");

  static SettingNames fromValue(String value) => switch (value) {
    "AutoLogon" => .autoLogon,
    "FirstLogonCommands" => .firstLogonCommands,
    _ => throw ArgumentError('Unknown SettingNames value: $value'),
  };
}
