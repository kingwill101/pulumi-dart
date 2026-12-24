import 'package:pulumi/pulumi.dart' as pulumi;

/// The algorithm used to generate the referenced DNSKEY.
enum DsRecordAlgorithmDomainsV1alpha2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  algorithmUnspecified("ALGORITHM_UNSPECIFIED"),
  rsamd5("RSAMD5"),
  dh("DH"),
  dsa("DSA"),
  ecc("ECC"),
  rsasha1("RSASHA1"),
  dsansec3sha1("DSANSEC3SHA1"),
  rsasha1nsec3sha1("RSASHA1NSEC3SHA1"),
  rsasha256("RSASHA256"),
  rsasha512("RSASHA512"),
  eccgost("ECCGOST"),
  ecdsap256sha256("ECDSAP256SHA256"),
  ecdsap384sha384("ECDSAP384SHA384"),
  ed25519("ED25519"),
  ed448("ED448"),
  indirect("INDIRECT"),
  privatedns("PRIVATEDNS"),
  privateoid("PRIVATEOID");

  static DsRecordAlgorithmDomainsV1alpha2 fromValue(String value) =>
      switch (value) {
        "ALGORITHM_UNSPECIFIED" => .algorithmUnspecified,
        "RSAMD5" => .rsamd5,
        "DH" => .dh,
        "DSA" => .dsa,
        "ECC" => .ecc,
        "RSASHA1" => .rsasha1,
        "DSANSEC3SHA1" => .dsansec3sha1,
        "RSASHA1NSEC3SHA1" => .rsasha1nsec3sha1,
        "RSASHA256" => .rsasha256,
        "RSASHA512" => .rsasha512,
        "ECCGOST" => .eccgost,
        "ECDSAP256SHA256" => .ecdsap256sha256,
        "ECDSAP384SHA384" => .ecdsap384sha384,
        "ED25519" => .ed25519,
        "ED448" => .ed448,
        "INDIRECT" => .indirect,
        "PRIVATEDNS" => .privatedns,
        "PRIVATEOID" => .privateoid,
        _ => throw ArgumentError(
          'Unknown DsRecordAlgorithmDomainsV1alpha2 value: $value',
        ),
      };
}
