import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the patch mode.
enum PatchModeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueImageDefault("ImageDefault"),
  valueAutomaticByPlatform("AutomaticByPlatform"),
  valueAutomaticByOS("AutomaticByOS"),
  valueManual("Manual");

  static PatchModeTypes fromValue(String value) => switch (value) {
    "ImageDefault" => .valueImageDefault,
    "AutomaticByPlatform" => .valueAutomaticByPlatform,
    "AutomaticByOS" => .valueAutomaticByOS,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown PatchModeTypes value: $value'),
  };
}
