import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the callout service, specifying the kind of external resource or service being accessed.
enum CalloutType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKusto("kusto"),
  valueSql("sql"),
  valueCosmosdb("cosmosdb"),
  valueExternalData("external_data"),
  valueAzureDigitalTwins("azure_digital_twins"),
  valueSandboxArtifacts("sandbox_artifacts"),
  valueWebapi("webapi"),
  valueMysql("mysql"),
  valuePostgresql("postgresql"),
  valueGenevametrics("genevametrics"),
  valueAzureOpenai("azure_openai");

  static CalloutType fromValue(String value) => switch (value) {
    "kusto" => .valueKusto,
    "sql" => .valueSql,
    "cosmosdb" => .valueCosmosdb,
    "external_data" => .valueExternalData,
    "azure_digital_twins" => .valueAzureDigitalTwins,
    "sandbox_artifacts" => .valueSandboxArtifacts,
    "webapi" => .valueWebapi,
    "mysql" => .valueMysql,
    "postgresql" => .valuePostgresql,
    "genevametrics" => .valueGenevametrics,
    "azure_openai" => .valueAzureOpenai,
    _ => throw ArgumentError('Unknown CalloutType value: $value'),
  };
}
