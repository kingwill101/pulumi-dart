import 'package:pulumi/pulumi.dart' as pulumi;

enum ResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlMi("SqlMi"),
  valueSqlVm("SqlVm"),
  valueSqlDb("SqlDb"),
  valueMongoToCosmosDbMongo("MongoToCosmosDbMongo");

  static ResourceType fromValue(String value) => switch (value) {
    "SqlMi" => .valueSqlMi,
    "SqlVm" => .valueSqlVm,
    "SqlDb" => .valueSqlDb,
    "MongoToCosmosDbMongo" => .valueMongoToCosmosDbMongo,
    _ => throw ArgumentError('Unknown ResourceType value: $value'),
  };
}
