import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
enum SslConfigCaSourceAlloydbV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  caSourceUnspecified("CA_SOURCE_UNSPECIFIED"),
  caSourceManaged("CA_SOURCE_MANAGED");

  static SslConfigCaSourceAlloydbV1alpha fromValue(String value) =>
      switch (value) {
        "CA_SOURCE_UNSPECIFIED" => .caSourceUnspecified,
        "CA_SOURCE_MANAGED" => .caSourceManaged,
        _ => throw ArgumentError(
          'Unknown SslConfigCaSourceAlloydbV1alpha value: $value',
        ),
      };
}
