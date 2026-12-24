import 'package:pulumi/pulumi.dart' as pulumi;

/// channel specifies which release channel the cluster is subscribed to.
enum ReleaseChannelChannelContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  rapid("RAPID"),
  regular("REGULAR"),
  stable("STABLE");

  static ReleaseChannelChannelContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED" => .unspecified,
        "RAPID" => .rapid,
        "REGULAR" => .regular,
        "STABLE" => .stable,
        _ => throw ArgumentError(
          'Unknown ReleaseChannelChannelContainerV1beta1 value: $value',
        ),
      };
}
