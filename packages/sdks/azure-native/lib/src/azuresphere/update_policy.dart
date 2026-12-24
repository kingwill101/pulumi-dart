import 'package:pulumi/pulumi.dart' as pulumi;

/// Update policy of the device group.
enum UpdatePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  updateAll("UpdateAll"),
  no3rdPartyAppUpdates("No3rdPartyAppUpdates");

  static UpdatePolicy fromValue(String value) => switch (value) {
    "UpdateAll" => .updateAll,
    "No3rdPartyAppUpdates" => .no3rdPartyAppUpdates,
    _ => throw ArgumentError('Unknown UpdatePolicy value: $value'),
  };
}
