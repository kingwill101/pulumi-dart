import 'package:pulumi/pulumi.dart' as pulumi;

/// The Gateway API release channel to use for Gateway API.
enum GatewayAPIConfigChannelContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  channelUnspecified("CHANNEL_UNSPECIFIED"),
  channelDisabled("CHANNEL_DISABLED"),
  channelExperimental("CHANNEL_EXPERIMENTAL"),
  channelStandard("CHANNEL_STANDARD");

  static GatewayAPIConfigChannelContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "CHANNEL_UNSPECIFIED" => .channelUnspecified,
        "CHANNEL_DISABLED" => .channelDisabled,
        "CHANNEL_EXPERIMENTAL" => .channelExperimental,
        "CHANNEL_STANDARD" => .channelStandard,
        _ => throw ArgumentError(
          'Unknown GatewayAPIConfigChannelContainerV1beta1 value: $value',
        ),
      };
}
