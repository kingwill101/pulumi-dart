import 'package:pulumi/pulumi.dart' as pulumi;

/// The alert rule kind
enum AlertRuleKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueScheduled("Scheduled"),
  valueMicrosoftSecurityIncidentCreation("MicrosoftSecurityIncidentCreation"),
  valueFusion("Fusion");

  static AlertRuleKind fromValue(String value) => switch (value) {
    "Scheduled" => .valueScheduled,
    "MicrosoftSecurityIncidentCreation" =>
      .valueMicrosoftSecurityIncidentCreation,
    "Fusion" => .valueFusion,
    _ => throw ArgumentError('Unknown AlertRuleKind value: $value'),
  };
}
