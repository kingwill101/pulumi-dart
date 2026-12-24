import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency of the time windows.
enum TumblingWindowFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  minute("Minute"),
  hour("Hour"),
  month("Month");

  static TumblingWindowFrequency fromValue(String value) => switch (value) {
    "Minute" => .minute,
    "Hour" => .hour,
    "Month" => .month,
    _ => throw ArgumentError('Unknown TumblingWindowFrequency value: $value'),
  };
}
