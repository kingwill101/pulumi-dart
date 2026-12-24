import 'package:pulumi/pulumi.dart' as pulumi;

/// The time cursor used in Summary rules bins processing, e.g. TimeGenerated.
enum TimeSelectorEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  timeGenerated("TimeGenerated");

  static TimeSelectorEnum fromValue(String value) => switch (value) {
    "TimeGenerated" => .timeGenerated,
    _ => throw ArgumentError('Unknown TimeSelectorEnum value: $value'),
  };
}
