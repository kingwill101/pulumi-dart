import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the units of time for scheduling update intervals for the knowledge source.
enum KnowledgeSourceUpdateFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  everySixHours("EverySixHours"),
  daily("Daily"),
  weekly("Weekly"),
  monthly("Monthly");

  static KnowledgeSourceUpdateFrequency fromValue(String value) =>
      switch (value) {
        "EverySixHours" => .everySixHours,
        "Daily" => .daily,
        "Weekly" => .weekly,
        "Monthly" => .monthly,
        _ => throw ArgumentError(
          'Unknown KnowledgeSourceUpdateFrequency value: $value',
        ),
      };
}
