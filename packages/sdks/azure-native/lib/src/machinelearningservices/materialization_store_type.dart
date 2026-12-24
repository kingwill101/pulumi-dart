import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the stores to which materialization should happen
enum MaterializationStoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  online("Online"),
  offline("Offline"),
  onlineAndOffline("OnlineAndOffline");

  static MaterializationStoreType fromValue(String value) => switch (value) {
    "None" => .none,
    "Online" => .online,
    "Offline" => .offline,
    "OnlineAndOffline" => .onlineAndOffline,
    _ => throw ArgumentError('Unknown MaterializationStoreType value: $value'),
  };
}
