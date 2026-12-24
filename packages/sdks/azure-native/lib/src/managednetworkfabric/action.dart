import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify action.
enum Action(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static Action fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown Action value: $value'),
  };
}
