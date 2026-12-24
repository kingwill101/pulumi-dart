import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for updating the instance.
enum UpdatePolicyModeAlloydbV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  default_("DEFAULT"),
  forceApply("FORCE_APPLY");

  static UpdatePolicyModeAlloydbV1beta fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "DEFAULT" => .default_,
        "FORCE_APPLY" => .forceApply,
        _ => throw ArgumentError(
          'Unknown UpdatePolicyModeAlloydbV1beta value: $value',
        ),
      };
}
