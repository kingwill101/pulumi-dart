import 'package:pulumi/pulumi.dart' as pulumi;

enum BuildOptionsSourceProvenanceHashItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  sha256("SHA256"),
  md5("MD5"),
  sha512("SHA512");

  static BuildOptionsSourceProvenanceHashItem fromValue(String value) =>
      switch (value) {
        "NONE" => .none,
        "SHA256" => .sha256,
        "MD5" => .md5,
        "SHA512" => .sha512,
        _ => throw ArgumentError(
          'Unknown BuildOptionsSourceProvenanceHashItem value: $value',
        ),
      };
}
