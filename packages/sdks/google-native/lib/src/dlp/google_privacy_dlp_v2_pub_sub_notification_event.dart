import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of event that triggers a Pub/Sub. At most one `PubSubNotification` per EventType is permitted.
enum GooglePrivacyDlpV2PubSubNotificationEvent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  newProfile("NEW_PROFILE"),
  changedProfile("CHANGED_PROFILE"),
  scoreIncreased("SCORE_INCREASED"),
  errorChanged("ERROR_CHANGED");

  static GooglePrivacyDlpV2PubSubNotificationEvent fromValue(String value) =>
      switch (value) {
        "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
        "NEW_PROFILE" => .newProfile,
        "CHANGED_PROFILE" => .changedProfile,
        "SCORE_INCREASED" => .scoreIncreased,
        "ERROR_CHANGED" => .errorChanged,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2PubSubNotificationEvent value: $value',
        ),
      };
}
