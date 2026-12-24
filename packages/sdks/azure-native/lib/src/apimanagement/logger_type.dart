import 'package:pulumi/pulumi.dart' as pulumi;

/// Logger type.
enum LoggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureEventHub("azureEventHub"),
  valueApplicationInsights("applicationInsights"),
  valueAzureMonitor("azureMonitor");

  static LoggerType fromValue(String value) => switch (value) {
    "azureEventHub" => .valueAzureEventHub,
    "applicationInsights" => .valueApplicationInsights,
    "azureMonitor" => .valueAzureMonitor,
    _ => throw ArgumentError('Unknown LoggerType value: $value'),
  };
}
