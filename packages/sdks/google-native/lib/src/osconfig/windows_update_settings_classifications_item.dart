import 'package:pulumi/pulumi.dart' as pulumi;

enum WindowsUpdateSettingsClassificationsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  classificationUnspecified("CLASSIFICATION_UNSPECIFIED"),
  critical("CRITICAL"),
  security("SECURITY"),
  definition("DEFINITION"),
  driver("DRIVER"),
  featurePack("FEATURE_PACK"),
  servicePack("SERVICE_PACK"),
  tool("TOOL"),
  updateRollup("UPDATE_ROLLUP"),
  update("UPDATE");

  static WindowsUpdateSettingsClassificationsItem fromValue(String value) =>
      switch (value) {
        "CLASSIFICATION_UNSPECIFIED" => .classificationUnspecified,
        "CRITICAL" => .critical,
        "SECURITY" => .security,
        "DEFINITION" => .definition,
        "DRIVER" => .driver,
        "FEATURE_PACK" => .featurePack,
        "SERVICE_PACK" => .servicePack,
        "TOOL" => .tool,
        "UPDATE_ROLLUP" => .updateRollup,
        "UPDATE" => .update,
        _ => throw ArgumentError(
          'Unknown WindowsUpdateSettingsClassificationsItem value: $value',
        ),
      };
}
