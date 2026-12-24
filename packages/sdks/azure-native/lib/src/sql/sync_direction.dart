import 'package:pulumi/pulumi.dart' as pulumi;

/// Sync direction of the sync member.
enum SyncDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBidirectional("Bidirectional"),
  valueOneWayMemberToHub("OneWayMemberToHub"),
  valueOneWayHubToMember("OneWayHubToMember");

  static SyncDirection fromValue(String value) => switch (value) {
    "Bidirectional" => .valueBidirectional,
    "OneWayMemberToHub" => .valueOneWayMemberToHub,
    "OneWayHubToMember" => .valueOneWayHubToMember,
    _ => throw ArgumentError('Unknown SyncDirection value: $value'),
  };
}
