import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type for connecting to the AmazonRdsForOracle database. Only used for Version 2.0.
enum AmazonRdsForOracleAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic");

  static AmazonRdsForOracleAuthenticationType fromValue(String value) =>
      switch (value) {
        "Basic" => .basic,
        _ => throw ArgumentError(
          'Unknown AmazonRdsForOracleAuthenticationType value: $value',
        ),
      };
}
