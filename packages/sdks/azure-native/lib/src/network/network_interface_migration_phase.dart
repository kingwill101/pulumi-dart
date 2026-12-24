import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration phase of Network Interface resource.
enum NetworkInterfaceMigrationPhase(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valuePrepare("Prepare"),
  valueCommit("Commit"),
  valueAbort("Abort"),
  valueCommitted("Committed");

  static NetworkInterfaceMigrationPhase fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Prepare" => .valuePrepare,
        "Commit" => .valueCommit,
        "Abort" => .valueAbort,
        "Committed" => .valueCommitted,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceMigrationPhase value: $value',
        ),
      };
}
