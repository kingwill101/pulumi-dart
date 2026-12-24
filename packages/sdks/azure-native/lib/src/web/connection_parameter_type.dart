import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the parameter
enum ConnectionParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("string"),
  valueSecurestring("securestring"),
  valueSecureobject("secureobject"),
  valueInt("int"),
  valueBool("bool"),
  valueObject("object"),
  valueArray("array"),
  valueOauthSetting("oauthSetting"),
  valueConnection("connection");

  static ConnectionParameterType fromValue(String value) => switch (value) {
    "string" => .valueString,
    "securestring" => .valueSecurestring,
    "secureobject" => .valueSecureobject,
    "int" => .valueInt,
    "bool" => .valueBool,
    "object" => .valueObject,
    "array" => .valueArray,
    "oauthSetting" => .valueOauthSetting,
    "connection" => .valueConnection,
    _ => throw ArgumentError('Unknown ConnectionParameterType value: $value'),
  };
}
