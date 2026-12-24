import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the event channel which represents the direction flow of events.
enum ChannelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePartnerTopic("PartnerTopic");

  static ChannelType fromValue(String value) => switch (value) {
    "PartnerTopic" => .valuePartnerTopic,
    _ => throw ArgumentError('Unknown ChannelType value: $value'),
  };
}
