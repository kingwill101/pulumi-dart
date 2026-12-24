import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to be taken after a logoff during the ramp up period.
enum SessionHandlingOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDeallocate("Deallocate");

  static SessionHandlingOperation fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Deallocate" => .valueDeallocate,
    _ => throw ArgumentError('Unknown SessionHandlingOperation value: $value'),
  };
}
