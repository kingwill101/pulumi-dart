import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the secret object which determines how the value of the secret object has to be
/// interpreted.
enum SecretObjectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOpaque("Opaque"),
  valueVaultsecret("Vaultsecret");

  static SecretObjectType fromValue(String value) => switch (value) {
    "Opaque" => .valueOpaque,
    "Vaultsecret" => .valueVaultsecret,
    _ => throw ArgumentError('Unknown SecretObjectType value: $value'),
  };
}
