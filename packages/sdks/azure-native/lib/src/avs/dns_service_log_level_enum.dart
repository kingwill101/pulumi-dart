import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS Service log level.
enum DnsServiceLogLevelEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEBUG("DEBUG"),
  iNFO("INFO"),
  wARNING("WARNING"),
  eRROR("ERROR"),
  fATAL("FATAL");

  static DnsServiceLogLevelEnum fromValue(String value) => switch (value) {
    "DEBUG" => .dEBUG,
    "INFO" => .iNFO,
    "WARNING" => .wARNING,
    "ERROR" => .eRROR,
    "FATAL" => .fATAL,
    _ => throw ArgumentError('Unknown DnsServiceLogLevelEnum value: $value'),
  };
}
