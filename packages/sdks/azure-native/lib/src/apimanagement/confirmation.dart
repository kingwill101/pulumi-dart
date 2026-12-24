import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the type of confirmation e-mail that will be sent to the newly created user.
enum Confirmation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSignup("signup"),
  valueInvite("invite");

  static Confirmation fromValue(String value) => switch (value) {
    "signup" => .valueSignup,
    "invite" => .valueInvite,
    _ => throw ArgumentError('Unknown Confirmation value: $value'),
  };
}
