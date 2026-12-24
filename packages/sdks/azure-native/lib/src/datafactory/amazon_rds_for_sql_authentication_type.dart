import 'package:pulumi/pulumi.dart' as pulumi;

/// The type used for authentication. Type: string.
enum AmazonRdsForSqlAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sQL("SQL"),
  windows("Windows");

  static AmazonRdsForSqlAuthenticationType fromValue(String value) =>
      switch (value) {
        "SQL" => .sQL,
        "Windows" => .windows,
        _ => throw ArgumentError(
          'Unknown AmazonRdsForSqlAuthenticationType value: $value',
        ),
      };
}
