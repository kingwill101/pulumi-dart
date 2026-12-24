import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU associated with the ledger
enum LedgerSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueBasic("Basic"),
  valueUnknown("Unknown");

  static LedgerSku fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Basic" => .valueBasic,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown LedgerSku value: $value'),
  };
}
