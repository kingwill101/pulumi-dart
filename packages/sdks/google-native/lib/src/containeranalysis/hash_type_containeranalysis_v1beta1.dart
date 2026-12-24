import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of hash that was performed.
enum HashTypeContaineranalysisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hashTypeUnspecified("HASH_TYPE_UNSPECIFIED"),
  sha256("SHA256"),
  goModuleH1("GO_MODULE_H1"),
  sha512("SHA512");

  static HashTypeContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "HASH_TYPE_UNSPECIFIED" => .hashTypeUnspecified,
        "SHA256" => .sha256,
        "GO_MODULE_H1" => .goModuleH1,
        "SHA512" => .sha512,
        _ => throw ArgumentError(
          'Unknown HashTypeContaineranalysisV1beta1 value: $value',
        ),
      };
}
