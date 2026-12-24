import 'package:pulumi/pulumi.dart' as pulumi;

/// action to be performed on the vms before bootstrapping the service fabric runtime.
enum VmSetupAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnableContainers("EnableContainers"),
  valueEnableHyperV("EnableHyperV");

  static VmSetupAction fromValue(String value) => switch (value) {
    "EnableContainers" => .valueEnableContainers,
    "EnableHyperV" => .valueEnableHyperV,
    _ => throw ArgumentError('Unknown VmSetupAction value: $value'),
  };
}
