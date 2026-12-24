import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
enum SslConfigCaSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  caSourceUnspecified("CA_SOURCE_UNSPECIFIED"),
  caSourceManaged("CA_SOURCE_MANAGED");

  static SslConfigCaSource fromValue(String value) => switch (value) {
    "CA_SOURCE_UNSPECIFIED" => .caSourceUnspecified,
    "CA_SOURCE_MANAGED" => .caSourceManaged,
    _ => throw ArgumentError('Unknown SslConfigCaSource value: $value'),
  };
}
