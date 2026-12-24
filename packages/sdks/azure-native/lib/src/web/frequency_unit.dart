import 'package:pulumi/pulumi.dart' as pulumi;

/// The unit of time for how often the backup should be executed (e.g. for weekly backup, this should be set to Day and FrequencyInterval should be set to 7)
enum FrequencyUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDay("Day"),
  valueHour("Hour");

  static FrequencyUnit fromValue(String value) => switch (value) {
    "Day" => .valueDay,
    "Hour" => .valueHour,
    _ => throw ArgumentError('Unknown FrequencyUnit value: $value'),
  };
}
