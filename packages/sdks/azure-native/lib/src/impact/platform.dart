import 'package:pulumi/pulumi.dart' as pulumi;

/// connector type
enum Platform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureMonitor("AzureMonitor");

  static Platform fromValue(String value) => switch (value) {
    "AzureMonitor" => .azureMonitor,
    _ => throw ArgumentError('Unknown Platform value: $value'),
  };
}
