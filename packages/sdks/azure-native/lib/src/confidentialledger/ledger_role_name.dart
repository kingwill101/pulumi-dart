import 'package:pulumi/pulumi.dart' as pulumi;

/// LedgerRole associated with the Security Principal of Ledger
enum LedgerRoleName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReader("Reader"),
  valueContributor("Contributor"),
  valueAdministrator("Administrator");

  static LedgerRoleName fromValue(String value) => switch (value) {
    "Reader" => .valueReader,
    "Contributor" => .valueContributor,
    "Administrator" => .valueAdministrator,
    _ => throw ArgumentError('Unknown LedgerRoleName value: $value'),
  };
}
