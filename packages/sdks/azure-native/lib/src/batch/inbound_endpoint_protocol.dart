import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the endpoint.
enum InboundEndpointProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("TCP"),
  uDP("UDP");

  static InboundEndpointProtocol fromValue(String value) => switch (value) {
    "TCP" => .tCP,
    "UDP" => .uDP,
    _ => throw ArgumentError('Unknown InboundEndpointProtocol value: $value'),
  };
}
