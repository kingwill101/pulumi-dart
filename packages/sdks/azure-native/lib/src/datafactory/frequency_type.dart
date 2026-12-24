import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of period in terms of 'Hour', 'Minute' or 'Second'.
enum FrequencyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hour("Hour"),
  minute("Minute"),
  second("Second");

  static FrequencyType fromValue(String value) => switch (value) {
    "Hour" => .hour,
    "Minute" => .minute,
    "Second" => .second,
    _ => throw ArgumentError('Unknown FrequencyType value: $value'),
  };
}
