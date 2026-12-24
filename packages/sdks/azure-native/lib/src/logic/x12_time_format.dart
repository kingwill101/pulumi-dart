import 'package:pulumi/pulumi.dart' as pulumi;

/// The group header time format.
enum X12TimeFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueHHMM("HHMM"),
  valueHHMMSS("HHMMSS"),
  valueHHMMSSdd("HHMMSSdd"),
  valueHHMMSSd("HHMMSSd");

  static X12TimeFormat fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "HHMM" => .valueHHMM,
    "HHMMSS" => .valueHHMMSS,
    "HHMMSSdd" => .valueHHMMSSdd,
    "HHMMSSd" => .valueHHMMSSd,
    _ => throw ArgumentError('Unknown X12TimeFormat value: $value'),
  };
}
