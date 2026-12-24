import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol of the stream
enum StreamProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUDP("UDP"),
  valueSRT("SRT"),
  valueRTP("RTP");

  static StreamProtocol fromValue(String value) => switch (value) {
    "UDP" => .valueUDP,
    "SRT" => .valueSRT,
    "RTP" => .valueRTP,
    _ => throw ArgumentError('Unknown StreamProtocol value: $value'),
  };
}
