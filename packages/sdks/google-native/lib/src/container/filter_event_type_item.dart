import 'package:pulumi/pulumi.dart' as pulumi;

enum FilterEventTypeItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  upgradeAvailableEvent("UPGRADE_AVAILABLE_EVENT"),
  upgradeEvent("UPGRADE_EVENT"),
  securityBulletinEvent("SECURITY_BULLETIN_EVENT");

  static FilterEventTypeItem fromValue(String value) => switch (value) {
    "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
    "UPGRADE_AVAILABLE_EVENT" => .upgradeAvailableEvent,
    "UPGRADE_EVENT" => .upgradeEvent,
    "SECURITY_BULLETIN_EVENT" => .securityBulletinEvent,
    _ => throw ArgumentError('Unknown FilterEventTypeItem value: $value'),
  };
}
