import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how evaluation is calculated, either based on calendar days or a rolling window.
enum EvaluationCalculationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  calendarDays("CalendarDays"),
  rollingDays("RollingDays");

  static EvaluationCalculationType fromValue(String value) => switch (value) {
    "CalendarDays" => .calendarDays,
    "RollingDays" => .rollingDays,
    _ => throw ArgumentError('Unknown EvaluationCalculationType value: $value'),
  };
}
