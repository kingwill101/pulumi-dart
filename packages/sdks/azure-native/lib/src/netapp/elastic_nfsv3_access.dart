import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows clients to access the volume with the NFSv3 protocol. Enable only for NFSv3 type volumes
enum ElasticNfsv3Access(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ElasticNfsv3Access fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ElasticNfsv3Access value: $value'),
  };
}
