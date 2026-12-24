import 'package:pulumi/pulumi.dart' as pulumi;

/// The password name "password1" or "password2"
enum TokenPasswordName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePassword1("password1"),
  valuePassword2("password2");

  static TokenPasswordName fromValue(String value) => switch (value) {
    "password1" => .valuePassword1,
    "password2" => .valuePassword2,
    _ => throw ArgumentError('Unknown TokenPasswordName value: $value'),
  };
}
