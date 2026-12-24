import 'package:pulumi/pulumi.dart' as pulumi;

/// The action of the command.
enum Action(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInstall("Install"),
  valueLaunch("Launch"),
  valueClose("Close"),
  valueUninstall("Uninstall"),
  valueCustom("Custom"),
  valueFlowDrivenCustom("FlowDrivenCustom");

  static Action fromValue(String value) => switch (value) {
    "Install" => .valueInstall,
    "Launch" => .valueLaunch,
    "Close" => .valueClose,
    "Uninstall" => .valueUninstall,
    "Custom" => .valueCustom,
    "FlowDrivenCustom" => .valueFlowDrivenCustom,
    _ => throw ArgumentError('Unknown Action value: $value'),
  };
}
