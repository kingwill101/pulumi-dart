import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum WebhookBuildType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bUILD("BUILD"),
  bUILDBATCH("BUILD_BATCH");

  static WebhookBuildType fromValue(String value) => switch (value) {
    "BUILD" => .bUILD,
    "BUILD_BATCH" => .bUILDBATCH,
    _ => throw ArgumentError('Unknown WebhookBuildType value: $value'),
  };
}
