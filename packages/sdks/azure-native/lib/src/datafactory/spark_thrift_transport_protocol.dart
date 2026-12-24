import 'package:pulumi/pulumi.dart' as pulumi;

/// The transport protocol to use in the Thrift layer.
enum SparkThriftTransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  binary("Binary"),
  sASL("SASL"),
  hTTP("HTTP ");

  static SparkThriftTransportProtocol fromValue(String value) =>
      switch (value) {
        "Binary" => .binary,
        "SASL" => .sASL,
        "HTTP " => .hTTP,
        _ => throw ArgumentError(
          'Unknown SparkThriftTransportProtocol value: $value',
        ),
      };
}
