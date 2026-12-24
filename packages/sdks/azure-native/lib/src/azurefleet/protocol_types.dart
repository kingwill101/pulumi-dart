import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the protocol of WinRM listener. Possible values are: **http,**
/// **https.**
enum ProtocolTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http("Http"),
  https("Https");

  static ProtocolTypes fromValue(String value) => switch (value) {
    "Http" => .http,
    "Https" => .https,
    _ => throw ArgumentError('Unknown ProtocolTypes value: $value'),
  };
}
