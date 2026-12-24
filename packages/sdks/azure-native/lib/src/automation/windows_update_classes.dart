import 'package:pulumi/pulumi.dart' as pulumi;

/// Update classification included in the software update configuration. A comma separated string with required values
enum WindowsUpdateClasses(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unclassified("Unclassified"),
  critical("Critical"),
  security("Security"),
  updateRollup("UpdateRollup"),
  featurePack("FeaturePack"),
  servicePack("ServicePack"),
  definition("Definition"),
  tools("Tools"),
  updates("Updates");

  static WindowsUpdateClasses fromValue(String value) => switch (value) {
    "Unclassified" => .unclassified,
    "Critical" => .critical,
    "Security" => .security,
    "UpdateRollup" => .updateRollup,
    "FeaturePack" => .featurePack,
    "ServicePack" => .servicePack,
    "Definition" => .definition,
    "Tools" => .tools,
    "Updates" => .updates,
    _ => throw ArgumentError('Unknown WindowsUpdateClasses value: $value'),
  };
}
