import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ClusterEndpointEncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nONE("NONE"),
  tLS("TLS");

  static ClusterEndpointEncryptionType fromValue(String value) =>
      switch (value) {
        "NONE" => .nONE,
        "TLS" => .tLS,
        _ => throw ArgumentError(
          'Unknown ClusterEndpointEncryptionType value: $value',
        ),
      };
}
