import 'package:pulumi/pulumi.dart' as pulumi;

/// The Gateway API release channel to use for Gateway API.
enum GatewayAPIConfigChannel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  channelUnspecified("CHANNEL_UNSPECIFIED"),
  channelDisabled("CHANNEL_DISABLED"),
  channelExperimental("CHANNEL_EXPERIMENTAL"),
  channelStandard("CHANNEL_STANDARD");

  static GatewayAPIConfigChannel fromValue(String value) => switch (value) {
    "CHANNEL_UNSPECIFIED" => .channelUnspecified,
    "CHANNEL_DISABLED" => .channelDisabled,
    "CHANNEL_EXPERIMENTAL" => .channelExperimental,
    "CHANNEL_STANDARD" => .channelStandard,
    _ => throw ArgumentError('Unknown GatewayAPIConfigChannel value: $value'),
  };
}
