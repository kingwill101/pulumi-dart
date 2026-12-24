import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the assessment mode.
enum AssessmentModeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueImageDefault("ImageDefault"),
  valueAutomaticByPlatform("AutomaticByPlatform");

  static AssessmentModeTypes fromValue(String value) => switch (value) {
    "ImageDefault" => .valueImageDefault,
    "AutomaticByPlatform" => .valueAutomaticByPlatform,
    _ => throw ArgumentError('Unknown AssessmentModeTypes value: $value'),
  };
}
