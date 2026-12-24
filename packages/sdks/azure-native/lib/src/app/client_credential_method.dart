import 'package:pulumi/pulumi.dart' as pulumi;

/// The method that should be used to authenticate the user.
enum ClientCredentialMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClientSecretPost("ClientSecretPost");

  static ClientCredentialMethod fromValue(String value) => switch (value) {
    "ClientSecretPost" => .valueClientSecretPost,
    _ => throw ArgumentError('Unknown ClientCredentialMethod value: $value'),
  };
}
