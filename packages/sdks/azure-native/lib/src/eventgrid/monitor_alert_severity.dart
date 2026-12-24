import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity that will be attached to every Alert fired through this event subscription.
/// This field must be provided.
enum MonitorAlertSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSev0("Sev0"),
  valueSev1("Sev1"),
  valueSev2("Sev2"),
  valueSev3("Sev3"),
  valueSev4("Sev4");

  static MonitorAlertSeverity fromValue(String value) => switch (value) {
    "Sev0" => .valueSev0,
    "Sev1" => .valueSev1,
    "Sev2" => .valueSev2,
    "Sev3" => .valueSev3,
    "Sev4" => .valueSev4,
    _ => throw ArgumentError('Unknown MonitorAlertSeverity value: $value'),
  };
}
