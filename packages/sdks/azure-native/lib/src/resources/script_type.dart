import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the script.
enum ScriptType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azurePowerShell("AzurePowerShell"),
  azureCLI("AzureCLI");

  static ScriptType fromValue(String value) => switch (value) {
    "AzurePowerShell" => .azurePowerShell,
    "AzureCLI" => .azureCLI,
    _ => throw ArgumentError('Unknown ScriptType value: $value'),
  };
}
