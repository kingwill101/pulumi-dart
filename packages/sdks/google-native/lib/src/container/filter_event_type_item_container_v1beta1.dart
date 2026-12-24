import 'package:pulumi/pulumi.dart' as pulumi;

enum FilterEventTypeItemContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  upgradeAvailableEvent("UPGRADE_AVAILABLE_EVENT"),
  upgradeEvent("UPGRADE_EVENT"),
  securityBulletinEvent("SECURITY_BULLETIN_EVENT");

  static FilterEventTypeItemContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
        "UPGRADE_AVAILABLE_EVENT" => .upgradeAvailableEvent,
        "UPGRADE_EVENT" => .upgradeEvent,
        "SECURITY_BULLETIN_EVENT" => .securityBulletinEvent,
        _ => throw ArgumentError(
          'Unknown FilterEventTypeItemContainerV1beta1 value: $value',
        ),
      };
}
