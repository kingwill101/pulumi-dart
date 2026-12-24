import 'package:pulumi/pulumi.dart' as pulumi;

/// When model data is collected to blob storage, we need to roll the data to different path to avoid logging all of them in a single blob file.
/// If the rolling rate is hour, all data will be collected in the blob path /yyyy/MM/dd/HH/.
/// If it's day, all data will be collected in blob path /yyyy/MM/dd/.
/// The other benefit of rolling path is that model monitoring ui is able to select a time range of data very quickly.
enum RollingRateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  year("Year"),
  month("Month"),
  day("Day"),
  hour("Hour"),
  minute("Minute");

  static RollingRateType fromValue(String value) => switch (value) {
    "Year" => .year,
    "Month" => .month,
    "Day" => .day,
    "Hour" => .hour,
    "Minute" => .minute,
    _ => throw ArgumentError('Unknown RollingRateType value: $value'),
  };
}
