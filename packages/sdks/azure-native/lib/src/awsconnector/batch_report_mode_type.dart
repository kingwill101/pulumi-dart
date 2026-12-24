import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum BatchReportModeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rEPORTAGGREGATEDBATCH("REPORT_AGGREGATED_BATCH"),
  rEPORTINDIVIDUALBUILDS("REPORT_INDIVIDUAL_BUILDS");

  static BatchReportModeType fromValue(String value) => switch (value) {
    "REPORT_AGGREGATED_BATCH" => .rEPORTAGGREGATEDBATCH,
    "REPORT_INDIVIDUAL_BUILDS" => .rEPORTINDIVIDUALBUILDS,
    _ => throw ArgumentError('Unknown BatchReportModeType value: $value'),
  };
}
