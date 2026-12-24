import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication Type
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKeyBased("KeyBased");

  static AuthenticationType fromValue(String value) => switch (value) {
    "KeyBased" => .valueKeyBased,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
