import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the database.
enum DatabaseState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOnline("Online"),
  valueRestoring("Restoring"),
  valueRecovering("Recovering"),
  valueRecoveryPending("RecoveryPending"),
  valueSuspect("Suspect"),
  valueEmergency("Emergency"),
  valueOffline("Offline"),
  valueCopying("Copying"),
  valueOfflineSecondary("OfflineSecondary");

  static DatabaseState fromValue(String value) => switch (value) {
    "Online" => .valueOnline,
    "Restoring" => .valueRestoring,
    "Recovering" => .valueRecovering,
    "RecoveryPending" => .valueRecoveryPending,
    "Suspect" => .valueSuspect,
    "Emergency" => .valueEmergency,
    "Offline" => .valueOffline,
    "Copying" => .valueCopying,
    "OfflineSecondary" => .valueOfflineSecondary,
    _ => throw ArgumentError('Unknown DatabaseState value: $value'),
  };
}
