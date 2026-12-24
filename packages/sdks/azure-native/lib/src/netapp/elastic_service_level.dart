import 'package:pulumi/pulumi.dart' as pulumi;

/// The service level of the elastic capacity pool
enum ElasticServiceLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zoneRedundant("ZoneRedundant");

  static ElasticServiceLevel fromValue(String value) => switch (value) {
    "ZoneRedundant" => .zoneRedundant,
    _ => throw ArgumentError('Unknown ElasticServiceLevel value: $value'),
  };
}
