import 'package:pulumi/pulumi.dart' as pulumi;

/// String mnemonic specifying the DNSSEC algorithm of this key.
enum DnsKeySpecAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rsasha1("rsasha1"),
  rsasha256("rsasha256"),
  rsasha512("rsasha512"),
  ecdsap256sha256("ecdsap256sha256"),
  ecdsap384sha384("ecdsap384sha384");

  static DnsKeySpecAlgorithm fromValue(String value) => switch (value) {
    "rsasha1" => .rsasha1,
    "rsasha256" => .rsasha256,
    "rsasha512" => .rsasha512,
    "ecdsap256sha256" => .ecdsap256sha256,
    "ecdsap384sha384" => .ecdsap384sha384,
    _ => throw ArgumentError('Unknown DnsKeySpecAlgorithm value: $value'),
  };
}
