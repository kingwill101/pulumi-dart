import 'package:pulumi/pulumi.dart' as pulumi;

enum ClientAuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueBody("Body");

  static ClientAuthenticationMethod fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Body" => .valueBody,
    _ => throw ArgumentError(
      'Unknown ClientAuthenticationMethod value: $value',
    ),
  };
}
