import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum IpamTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  advanced("advanced"),
  free("free");

  static IpamTier fromValue(String value) => switch (value) {
    "advanced" => .advanced,
    "free" => .free,
    _ => throw ArgumentError('Unknown IpamTier value: $value'),
  };
}
