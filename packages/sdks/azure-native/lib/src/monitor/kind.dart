import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of scheduled query rule. The default is LogAlert.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLogAlert("LogAlert"),
  valueSimpleLogAlert("SimpleLogAlert"),
  valueLogToMetric("LogToMetric");

  static Kind fromValue(String value) => switch (value) {
    "LogAlert" => .valueLogAlert,
    "SimpleLogAlert" => .valueSimpleLogAlert,
    "LogToMetric" => .valueLogToMetric,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
