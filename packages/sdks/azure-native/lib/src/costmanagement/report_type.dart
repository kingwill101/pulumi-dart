import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the report. Usage represents actual usage, forecast represents forecasted data and UsageAndForecast represents both usage and forecasted data. Actual usage and forecasted data can be differentiated based on dates.
enum ReportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUsage("Usage");

  static ReportType fromValue(String value) => switch (value) {
    "Usage" => .valueUsage,
    _ => throw ArgumentError('Unknown ReportType value: $value'),
  };
}
