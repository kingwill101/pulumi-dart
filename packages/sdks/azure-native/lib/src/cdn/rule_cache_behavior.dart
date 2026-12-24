import 'package:pulumi/pulumi.dart' as pulumi;

/// Caching behavior for the requests
enum RuleCacheBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  honorOrigin("HonorOrigin"),
  overrideAlways("OverrideAlways"),
  overrideIfOriginMissing("OverrideIfOriginMissing");

  static RuleCacheBehavior fromValue(String value) => switch (value) {
    "HonorOrigin" => .honorOrigin,
    "OverrideAlways" => .overrideAlways,
    "OverrideIfOriginMissing" => .overrideIfOriginMissing,
    _ => throw ArgumentError('Unknown RuleCacheBehavior value: $value'),
  };
}
