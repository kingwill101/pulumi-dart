import 'package:pulumi/pulumi.dart' as pulumi;

/// channel specifies which release channel the cluster is subscribed to.
enum ReleaseChannelChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  rapid("RAPID"),
  regular("REGULAR"),
  stable("STABLE");

  static ReleaseChannelChannel fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "RAPID" => .rapid,
    "REGULAR" => .regular,
    "STABLE" => .stable,
    _ => throw ArgumentError('Unknown ReleaseChannelChannel value: $value'),
  };
}
