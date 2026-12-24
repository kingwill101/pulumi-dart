import 'package:pulumi/pulumi.dart' as pulumi;

enum APIKeySource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHEADER("HEADER"),
  valueAUTHORIZER("AUTHORIZER");

  static APIKeySource fromValue(String value) => switch (value) {
    "HEADER" => .valueHEADER,
    "AUTHORIZER" => .valueAUTHORIZER,
    _ => throw ArgumentError('Unknown APIKeySource value: $value'),
  };
}
