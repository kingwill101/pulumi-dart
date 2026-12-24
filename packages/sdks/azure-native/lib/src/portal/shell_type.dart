import 'package:pulumi/pulumi.dart' as pulumi;

/// The shell type of the cloud shell.
enum ShellType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBash("bash"),
  valuePwsh("pwsh"),
  valuePowershell("powershell");

  static ShellType fromValue(String value) => switch (value) {
    "bash" => .valueBash,
    "pwsh" => .valuePwsh,
    "powershell" => .valuePowershell,
    _ => throw ArgumentError('Unknown ShellType value: $value'),
  };
}
