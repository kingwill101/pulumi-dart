import 'package:pulumi/pulumi.dart' as pulumi;

/// The write behavior for the operation.
enum DynamicsSinkWriteBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  upsert("Upsert");

  static DynamicsSinkWriteBehavior fromValue(String value) => switch (value) {
    "Upsert" => .upsert,
    _ => throw ArgumentError('Unknown DynamicsSinkWriteBehavior value: $value'),
  };
}
