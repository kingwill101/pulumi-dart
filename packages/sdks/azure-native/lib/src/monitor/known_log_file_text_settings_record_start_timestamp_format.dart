import 'package:pulumi/pulumi.dart' as pulumi;

/// One of the supported timestamp formats
enum KnownLogFileTextSettingsRecordStartTimestampFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueISO8601("ISO 8601"),
  valueYYYYMMDDHHMMSS("YYYY-MM-DD HH:MM:SS"),
  valueMDYYYYHHMMSSAMPM("M/D/YYYY HH:MM:SS AM/PM"),
  valueMonDDYYYYHHMMSS("Mon DD, YYYY HH:MM:SS"),
  valueYyMMddHHMmSs("yyMMdd HH:mm:ss"),
  valueDdMMyyHHMmSs("ddMMyy HH:mm:ss"),
  valueMMMDHhMmSs("MMM d hh:mm:ss"),
  valueDdMMMYyyyHHMmSsZzz("dd/MMM/yyyy:HH:mm:ss zzz"),
  valueYyyyMMDdTHHMmSsK("yyyy-MM-ddTHH:mm:ssK");

  static KnownLogFileTextSettingsRecordStartTimestampFormat fromValue(
    String value,
  ) => switch (value) {
    "ISO 8601" => .valueISO8601,
    "YYYY-MM-DD HH:MM:SS" => .valueYYYYMMDDHHMMSS,
    "M/D/YYYY HH:MM:SS AM/PM" => .valueMDYYYYHHMMSSAMPM,
    "Mon DD, YYYY HH:MM:SS" => .valueMonDDYYYYHHMMSS,
    "yyMMdd HH:mm:ss" => .valueYyMMddHHMmSs,
    "ddMMyy HH:mm:ss" => .valueDdMMyyHHMmSs,
    "MMM d hh:mm:ss" => .valueMMMDHhMmSs,
    "dd/MMM/yyyy:HH:mm:ss zzz" => .valueDdMMMYyyyHHMmSsZzz,
    "yyyy-MM-ddTHH:mm:ssK" => .valueYyyyMMDdTHHMmSsK,
    _ => throw ArgumentError(
      'Unknown KnownLogFileTextSettingsRecordStartTimestampFormat value: $value',
    ),
  };
}
