import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of an established TLS connection.
enum SslProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tLSv1("TLSv1"),
  tLSv11("TLSv1.1"),
  tLSv12("TLSv1.2");

  static SslProtocol fromValue(String value) => switch (value) {
    "TLSv1" => .tLSv1,
    "TLSv1.1" => .tLSv11,
    "TLSv1.2" => .tLSv12,
    _ => throw ArgumentError('Unknown SslProtocol value: $value'),
  };
}
