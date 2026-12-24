import 'package:pulumi/pulumi.dart' as pulumi;

/// Property that determines whether a given availability replica can run in synchronous-commit mode
enum ArcSqlServerAvailabilityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSYNCHRONOUSCOMMIT("SYNCHRONOUS_COMMIT"),
  valueASYNCHRONOUSCOMMIT("ASYNCHRONOUS_COMMIT");

  static ArcSqlServerAvailabilityMode fromValue(String value) =>
      switch (value) {
        "SYNCHRONOUS_COMMIT" => .valueSYNCHRONOUSCOMMIT,
        "ASYNCHRONOUS_COMMIT" => .valueASYNCHRONOUSCOMMIT,
        _ => throw ArgumentError(
          'Unknown ArcSqlServerAvailabilityMode value: $value',
        ),
      };
}
