import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration phase of Public IP Address.
enum PublicIPAddressMigrationPhase(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valuePrepare("Prepare"),
  valueCommit("Commit"),
  valueAbort("Abort"),
  valueCommitted("Committed");

  static PublicIPAddressMigrationPhase fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Prepare" => .valuePrepare,
        "Commit" => .valueCommit,
        "Abort" => .valueAbort,
        "Committed" => .valueCommitted,
        _ => throw ArgumentError(
          'Unknown PublicIPAddressMigrationPhase value: $value',
        ),
      };
}
