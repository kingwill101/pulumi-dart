import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows clients to access the volume with at least NFSv4.1 protocol.
enum ElasticNfsv4Access(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ElasticNfsv4Access fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown ElasticNfsv4Access value: $value'),
  };
}
