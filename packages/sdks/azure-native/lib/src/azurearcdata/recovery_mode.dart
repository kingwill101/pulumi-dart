import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the database.
enum RecoveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFull("Full"),
  valueBulkLogged("Bulk-logged"),
  valueSimple("Simple");

  static RecoveryMode fromValue(String value) => switch (value) {
    "Full" => .valueFull,
    "Bulk-logged" => .valueBulkLogged,
    "Simple" => .valueSimple,
    _ => throw ArgumentError('Unknown RecoveryMode value: $value'),
  };
}
