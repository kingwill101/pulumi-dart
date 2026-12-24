import 'package:pulumi/pulumi.dart' as pulumi;

/// The stack type for this interconnect attachment to identify whether the IPv6 feature is enabled or not. If not specified, IPV4_ONLY will be used. This field can be both set at interconnect attachments creation and update interconnect attachment operations.
enum InterconnectAttachmentStackTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ipv4Ipv6("IPV4_IPV6"),
  ipv4Only("IPV4_ONLY");

  static InterconnectAttachmentStackTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "IPV4_IPV6" => .ipv4Ipv6,
        "IPV4_ONLY" => .ipv4Only,
        _ => throw ArgumentError(
          'Unknown InterconnectAttachmentStackTypeComputeBeta value: $value',
        ),
      };
}
