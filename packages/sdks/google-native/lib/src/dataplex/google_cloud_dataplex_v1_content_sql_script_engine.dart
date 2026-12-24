import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Query Engine to be used for the Sql Query.
enum GoogleCloudDataplexV1ContentSqlScriptEngine(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  queryEngineUnspecified("QUERY_ENGINE_UNSPECIFIED"),
  spark("SPARK");

  static GoogleCloudDataplexV1ContentSqlScriptEngine fromValue(String value) =>
      switch (value) {
        "QUERY_ENGINE_UNSPECIFIED" => .queryEngineUnspecified,
        "SPARK" => .spark,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1ContentSqlScriptEngine value: $value',
        ),
      };
}
