import 'package:pulumi/pulumi.dart' as pulumi;

/// The upgrade channel for auto upgrade. The default is 'none'. For more information see [setting the AKS cluster auto-upgrade channel](https://docs.microsoft.com/azure/aks/upgrade-cluster#set-auto-upgrade-channel).
enum UpgradeChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRapid("rapid"),
  valueStable("stable"),
  valuePatch("patch"),
  valueNodeImage("node-image"),
  valueNone("none");

  static UpgradeChannel fromValue(String value) => switch (value) {
    "rapid" => .valueRapid,
    "stable" => .valueStable,
    "patch" => .valuePatch,
    "node-image" => .valueNodeImage,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown UpgradeChannel value: $value'),
  };
}
