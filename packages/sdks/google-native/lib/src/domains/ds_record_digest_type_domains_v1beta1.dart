import 'package:pulumi/pulumi.dart' as pulumi;

/// The hash function used to generate the digest of the referenced DNSKEY.
enum DsRecordDigestTypeDomainsV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  digestTypeUnspecified("DIGEST_TYPE_UNSPECIFIED"),
  sha1("SHA1"),
  sha256("SHA256"),
  gost3411("GOST3411"),
  sha384("SHA384");

  static DsRecordDigestTypeDomainsV1beta1 fromValue(String value) =>
      switch (value) {
        "DIGEST_TYPE_UNSPECIFIED" => .digestTypeUnspecified,
        "SHA1" => .sha1,
        "SHA256" => .sha256,
        "GOST3411" => .gost3411,
        "SHA384" => .sha384,
        _ => throw ArgumentError(
          'Unknown DsRecordDigestTypeDomainsV1beta1 value: $value',
        ),
      };
}
