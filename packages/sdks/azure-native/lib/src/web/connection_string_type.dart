import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of database.
enum ConnectionStringType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMySql("MySql"),
  valueSQLServer("SQLServer"),
  valueSQLAzure("SQLAzure"),
  valueCustom("Custom"),
  valueNotificationHub("NotificationHub"),
  valueServiceBus("ServiceBus"),
  valueEventHub("EventHub"),
  valueApiHub("ApiHub"),
  valueDocDb("DocDb"),
  valueRedisCache("RedisCache"),
  valuePostgreSQL("PostgreSQL");

  static ConnectionStringType fromValue(String value) => switch (value) {
    "MySql" => .valueMySql,
    "SQLServer" => .valueSQLServer,
    "SQLAzure" => .valueSQLAzure,
    "Custom" => .valueCustom,
    "NotificationHub" => .valueNotificationHub,
    "ServiceBus" => .valueServiceBus,
    "EventHub" => .valueEventHub,
    "ApiHub" => .valueApiHub,
    "DocDb" => .valueDocDb,
    "RedisCache" => .valueRedisCache,
    "PostgreSQL" => .valuePostgreSQL,
    _ => throw ArgumentError('Unknown ConnectionStringType value: $value'),
  };
}
