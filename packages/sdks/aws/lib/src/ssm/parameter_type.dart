import 'package:pulumi/pulumi.dart' as pulumi;

enum ParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("String"),
  valueStringList("StringList"),
  valueSecureString("SecureString");

  static ParameterType fromValue(String value) => switch (value) {
    "String" => .valueString,
    "StringList" => .valueStringList,
    "SecureString" => .valueSecureString,
    _ => throw ArgumentError('Unknown ParameterType value: $value'),
  };
}
