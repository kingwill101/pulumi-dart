import 'package:pulumi/pulumi.dart' as pulumi;

/// Available from Api-Version 2019-07-01 onwards, it represents whether the
/// specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4. Possible
/// values are: 'IPv4' and 'IPv6'.
enum IPVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iPv4("IPv4"),
  iPv6("IPv6");

  static IPVersion fromValue(String value) => switch (value) {
    "IPv4" => .iPv4,
    "IPv6" => .iPv6,
    _ => throw ArgumentError('Unknown IPVersion value: $value'),
  };
}
