import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The origin that indicates where this integration is coming from.
enum VersionOrigin(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  ui("UI"),
  piperV2("PIPER_V2"),
  piperV3("PIPER_V3"),
  applicationIpProvisioning("APPLICATION_IP_PROVISIONING"),
  testCase("TEST_CASE");

  static VersionOrigin fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "UI" => .ui,
    "PIPER_V2" => .piperV2,
    "PIPER_V3" => .piperV3,
    "APPLICATION_IP_PROVISIONING" => .applicationIpProvisioning,
    "TEST_CASE" => .testCase,
    _ => throw ArgumentError('Unknown VersionOrigin value: $value'),
  };
}
