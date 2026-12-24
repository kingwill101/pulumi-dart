import 'package:pulumi/pulumi.dart' as pulumi;

/// To check whether monitoring of internal network is enabled or not.
enum IsMonitoringEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static IsMonitoringEnabled fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown IsMonitoringEnabled value: $value'),
  };
}
