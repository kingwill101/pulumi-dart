import 'package:pulumi/pulumi.dart' as pulumi;

enum CVSSAuthentication(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authenticationUnspecified("AUTHENTICATION_UNSPECIFIED"),
  authenticationMultiple("AUTHENTICATION_MULTIPLE"),
  authenticationSingle("AUTHENTICATION_SINGLE"),
  authenticationNone("AUTHENTICATION_NONE");

  static CVSSAuthentication fromValue(String value) => switch (value) {
    "AUTHENTICATION_UNSPECIFIED" => .authenticationUnspecified,
    "AUTHENTICATION_MULTIPLE" => .authenticationMultiple,
    "AUTHENTICATION_SINGLE" => .authenticationSingle,
    "AUTHENTICATION_NONE" => .authenticationNone,
    _ => throw ArgumentError('Unknown CVSSAuthentication value: $value'),
  };
}
