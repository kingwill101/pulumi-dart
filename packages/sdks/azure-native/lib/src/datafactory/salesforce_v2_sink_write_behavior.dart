import 'package:pulumi/pulumi.dart' as pulumi;

/// The write behavior for the operation. Default is Insert.
enum SalesforceV2SinkWriteBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  insert("Insert"),
  upsert("Upsert");

  static SalesforceV2SinkWriteBehavior fromValue(String value) =>
      switch (value) {
        "Insert" => .insert,
        "Upsert" => .upsert,
        _ => throw ArgumentError(
          'Unknown SalesforceV2SinkWriteBehavior value: $value',
        ),
      };
}
