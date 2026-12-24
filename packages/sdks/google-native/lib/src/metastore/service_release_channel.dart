import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The release channel of the service. If unspecified, defaults to STABLE.
enum ServiceReleaseChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  releaseChannelUnspecified("RELEASE_CHANNEL_UNSPECIFIED"),
  canary("CANARY"),
  stable("STABLE");

  static ServiceReleaseChannel fromValue(String value) => switch (value) {
    "RELEASE_CHANNEL_UNSPECIFIED" => .releaseChannelUnspecified,
    "CANARY" => .canary,
    "STABLE" => .stable,
    _ => throw ArgumentError('Unknown ServiceReleaseChannel value: $value'),
  };
}
