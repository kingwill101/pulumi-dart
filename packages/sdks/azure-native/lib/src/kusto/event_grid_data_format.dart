import 'package:pulumi/pulumi.dart' as pulumi;

/// The data format of the message. Optionally the data format can be added to each message.
enum EventGridDataFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMULTIJSON("MULTIJSON"),
  valueJSON("JSON"),
  valueCSV("CSV"),
  valueTSV("TSV"),
  valueSCSV("SCSV"),
  valueSOHSV("SOHSV"),
  valuePSV("PSV"),
  valueTXT("TXT"),
  valueRAW("RAW"),
  valueSINGLEJSON("SINGLEJSON"),
  valueAVRO("AVRO"),
  valueTSVE("TSVE"),
  valuePARQUET("PARQUET"),
  valueORC("ORC"),
  valueAPACHEAVRO("APACHEAVRO"),
  valueW3CLOGFILE("W3CLOGFILE");

  static EventGridDataFormat fromValue(String value) => switch (value) {
    "MULTIJSON" => .valueMULTIJSON,
    "JSON" => .valueJSON,
    "CSV" => .valueCSV,
    "TSV" => .valueTSV,
    "SCSV" => .valueSCSV,
    "SOHSV" => .valueSOHSV,
    "PSV" => .valuePSV,
    "TXT" => .valueTXT,
    "RAW" => .valueRAW,
    "SINGLEJSON" => .valueSINGLEJSON,
    "AVRO" => .valueAVRO,
    "TSVE" => .valueTSVE,
    "PARQUET" => .valuePARQUET,
    "ORC" => .valueORC,
    "APACHEAVRO" => .valueAPACHEAVRO,
    "W3CLOGFILE" => .valueW3CLOGFILE,
    _ => throw ArgumentError('Unknown EventGridDataFormat value: $value'),
  };
}
