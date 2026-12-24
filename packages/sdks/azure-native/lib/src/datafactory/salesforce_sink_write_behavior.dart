import 'package:pulumi/pulumi.dart' as pulumi;

/// The write behavior for the operation. Default is Insert.
enum SalesforceSinkWriteBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  insert("Insert"),
  upsert("Upsert");

  static SalesforceSinkWriteBehavior fromValue(String value) => switch (value) {
    "Insert" => .insert,
    "Upsert" => .upsert,
    _ => throw ArgumentError(
      'Unknown SalesforceSinkWriteBehavior value: $value',
    ),
  };
}
