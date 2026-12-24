import 'package:pulumi/pulumi.dart' as pulumi;

/// All or CloudOnly, All users in AAD are synced to AAD DS domain or only users actively syncing in the cloud
enum SyncScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAll("All"),
  valueCloudOnly("CloudOnly");

  static SyncScope fromValue(String value) => switch (value) {
    "All" => .valueAll,
    "CloudOnly" => .valueCloudOnly,
    _ => throw ArgumentError('Unknown SyncScope value: $value'),
  };
}
