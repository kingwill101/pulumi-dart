import 'package:pulumi/pulumi.dart' as pulumi;

/// The method that should be used to authenticate the user.
enum Method(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClientSecretPost("ClientSecretPost");

  static Method fromValue(String value) => switch (value) {
    "ClientSecretPost" => .valueClientSecretPost,
    _ => throw ArgumentError('Unknown Method value: $value'),
  };
}
