import 'package:pulumi/pulumi.dart' as pulumi;

enum PortMappingProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("tcp"),
  uDP("udp");

  static PortMappingProtocol fromValue(String value) => switch (value) {
    "tcp" => .tCP,
    "udp" => .uDP,
    _ => throw ArgumentError('Unknown PortMappingProtocol value: $value'),
  };
}
