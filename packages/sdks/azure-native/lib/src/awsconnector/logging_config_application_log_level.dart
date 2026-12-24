import 'package:pulumi/pulumi.dart' as pulumi;

/// Set this property to filter the application logs for your function that Lambda sends to CloudWatch. Lambda only sends application logs at the selected level of detail and lower, where ``TRACE`` is the highest level and ``FATAL`` is the lowest.
enum LoggingConfigApplicationLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEBUG("DEBUG"),
  eRROR("ERROR"),
  fATAL("FATAL"),
  iNFO("INFO"),
  tRACE("TRACE"),
  wARN("WARN");

  static LoggingConfigApplicationLogLevel fromValue(String value) =>
      switch (value) {
        "DEBUG" => .dEBUG,
        "ERROR" => .eRROR,
        "FATAL" => .fATAL,
        "INFO" => .iNFO,
        "TRACE" => .tRACE,
        "WARN" => .wARN,
        _ => throw ArgumentError(
          'Unknown LoggingConfigApplicationLogLevel value: $value',
        ),
      };
}
