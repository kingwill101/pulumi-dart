import 'package:pulumi/pulumi.dart' as pulumi;

/// The classification reason the incident was closed with
enum IncidentClassificationReason(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSuspiciousActivity("SuspiciousActivity"),
  valueSuspiciousButExpected("SuspiciousButExpected"),
  valueIncorrectAlertLogic("IncorrectAlertLogic"),
  valueInaccurateData("InaccurateData");

  static IncidentClassificationReason fromValue(String value) =>
      switch (value) {
        "SuspiciousActivity" => .valueSuspiciousActivity,
        "SuspiciousButExpected" => .valueSuspiciousButExpected,
        "IncorrectAlertLogic" => .valueIncorrectAlertLogic,
        "InaccurateData" => .valueInaccurateData,
        _ => throw ArgumentError(
          'Unknown IncidentClassificationReason value: $value',
        ),
      };
}
