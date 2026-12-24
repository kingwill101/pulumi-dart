import 'package:pulumi/pulumi.dart' as pulumi;

/// The entity query kind
enum EntityTimelineKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActivity("Activity"),
  valueBookmark("Bookmark"),
  valueSecurityAlert("SecurityAlert"),
  valueAnomaly("Anomaly");

  static EntityTimelineKind fromValue(String value) => switch (value) {
    "Activity" => .valueActivity,
    "Bookmark" => .valueBookmark,
    "SecurityAlert" => .valueSecurityAlert,
    "Anomaly" => .valueAnomaly,
    _ => throw ArgumentError('Unknown EntityTimelineKind value: $value'),
  };
}
