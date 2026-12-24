import 'package:pulumi/pulumi.dart' as pulumi;

/// The action of IP ACL rule.
enum Action(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow");

  static Action fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    _ => throw ArgumentError('Unknown Action value: $value'),
  };
}
