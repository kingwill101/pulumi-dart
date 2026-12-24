import 'package:pulumi/pulumi.dart' as pulumi;

/// The App Engine integration mode to use for this database.
enum DatabaseAppEngineIntegrationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  appEngineIntegrationModeUnspecified(
    "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED",
  ),
  enabled("ENABLED"),
  disabled("DISABLED");

  static DatabaseAppEngineIntegrationMode fromValue(String value) =>
      switch (value) {
        "APP_ENGINE_INTEGRATION_MODE_UNSPECIFIED" =>
          .appEngineIntegrationModeUnspecified,
        "ENABLED" => .enabled,
        "DISABLED" => .disabled,
        _ => throw ArgumentError(
          'Unknown DatabaseAppEngineIntegrationMode value: $value',
        ),
      };
}
