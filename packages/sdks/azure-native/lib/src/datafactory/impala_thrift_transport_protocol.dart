import 'package:pulumi/pulumi.dart' as pulumi;

/// The transport protocol to use in the Thrift layer (for V2 only). Default value is Binary.
enum ImpalaThriftTransportProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  binary("Binary"),
  hTTP("HTTP");

  static ImpalaThriftTransportProtocol fromValue(String value) =>
      switch (value) {
        "Binary" => .binary,
        "HTTP" => .hTTP,
        _ => throw ArgumentError(
          'Unknown ImpalaThriftTransportProtocol value: $value',
        ),
      };
}
