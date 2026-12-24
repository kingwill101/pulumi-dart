import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the network protocol of the agent. When not specified, the default value of NetworkProtocol NETWORK_PROTOCOL_HTTPS is used.
enum S3CompatibleMetadataProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  networkProtocolUnspecified("NETWORK_PROTOCOL_UNSPECIFIED"),
  networkProtocolHttps("NETWORK_PROTOCOL_HTTPS"),
  networkProtocolHttp("NETWORK_PROTOCOL_HTTP");

  static S3CompatibleMetadataProtocol fromValue(String value) =>
      switch (value) {
        "NETWORK_PROTOCOL_UNSPECIFIED" => .networkProtocolUnspecified,
        "NETWORK_PROTOCOL_HTTPS" => .networkProtocolHttps,
        "NETWORK_PROTOCOL_HTTP" => .networkProtocolHttp,
        _ => throw ArgumentError(
          'Unknown S3CompatibleMetadataProtocol value: $value',
        ),
      };
}
