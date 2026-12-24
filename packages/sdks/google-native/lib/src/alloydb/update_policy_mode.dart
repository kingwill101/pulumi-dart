import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode for updating the instance.
enum UpdatePolicyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  default_("DEFAULT"),
  forceApply("FORCE_APPLY");

  static UpdatePolicyMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "DEFAULT" => .default_,
    "FORCE_APPLY" => .forceApply,
    _ => throw ArgumentError('Unknown UpdatePolicyMode value: $value'),
  };
}
