import 'package:pulumi/pulumi.dart' as pulumi;

/// Log level for DNS queries in localDNS.
enum LocalDNSQueryLogging(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueError("Error"),
  valueLog("Log");

  static LocalDNSQueryLogging fromValue(String value) => switch (value) {
    "Error" => .valueError,
    "Log" => .valueLog,
    _ => throw ArgumentError('Unknown LocalDNSQueryLogging value: $value'),
  };
}
