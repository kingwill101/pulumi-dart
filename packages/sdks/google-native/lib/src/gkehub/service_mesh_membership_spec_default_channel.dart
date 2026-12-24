import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines which release channel to use for default injection and service mesh APIs.
enum ServiceMeshMembershipSpecDefaultChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  channelUnspecified("CHANNEL_UNSPECIFIED"),
  rapid("RAPID"),
  regular("REGULAR"),
  stable("STABLE");

  static ServiceMeshMembershipSpecDefaultChannel fromValue(String value) =>
      switch (value) {
        "CHANNEL_UNSPECIFIED" => .channelUnspecified,
        "RAPID" => .rapid,
        "REGULAR" => .regular,
        "STABLE" => .stable,
        _ => throw ArgumentError(
          'Unknown ServiceMeshMembershipSpecDefaultChannel value: $value',
        ),
      };
}
