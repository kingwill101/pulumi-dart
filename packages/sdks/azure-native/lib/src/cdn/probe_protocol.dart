import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol to use for health probe.
enum ProbeProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSet("NotSet"),
  valueHttp("Http"),
  valueHttps("Https");

  static ProbeProtocol fromValue(String value) => switch (value) {
    "NotSet" => .valueNotSet,
    "Http" => .valueHttp,
    "Https" => .valueHttps,
    _ => throw ArgumentError('Unknown ProbeProtocol value: $value'),
  };
}
