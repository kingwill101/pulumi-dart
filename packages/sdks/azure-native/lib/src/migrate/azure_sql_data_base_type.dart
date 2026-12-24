import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure PAAS SQL instance type.
enum AzureSqlDataBaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  automatic("Automatic"),
  singleDatabase("SingleDatabase"),
  elasticPool("ElasticPool");

  static AzureSqlDataBaseType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Automatic" => .automatic,
    "SingleDatabase" => .singleDatabase,
    "ElasticPool" => .elasticPool,
    _ => throw ArgumentError('Unknown AzureSqlDataBaseType value: $value'),
  };
}
