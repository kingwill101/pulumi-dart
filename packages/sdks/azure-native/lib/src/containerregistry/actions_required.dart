import 'package:pulumi/pulumi.dart' as pulumi;

/// A message indicating if changes on the service provider require any updates on the consumer.
enum ActionsRequired(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueRecreate("Recreate");

  static ActionsRequired fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Recreate" => .valueRecreate,
    _ => throw ArgumentError('Unknown ActionsRequired value: $value'),
  };
}
