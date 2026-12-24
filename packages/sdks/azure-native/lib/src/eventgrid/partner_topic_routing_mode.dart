import 'package:pulumi/pulumi.dart' as pulumi;

/// This determines if events published to this partner namespace should use the source attribute in the event payload
/// or use the channel name in the header when matching to the partner topic. If none is specified, source attribute routing will be used to match the partner topic.
enum PartnerTopicRoutingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSourceEventAttribute("SourceEventAttribute"),
  valueChannelNameHeader("ChannelNameHeader");

  static PartnerTopicRoutingMode fromValue(String value) => switch (value) {
    "SourceEventAttribute" => .valueSourceEventAttribute,
    "ChannelNameHeader" => .valueChannelNameHeader,
    _ => throw ArgumentError('Unknown PartnerTopicRoutingMode value: $value'),
  };
}
