import 'package:pulumi/pulumi.dart' as pulumi;

/// The scheme.
enum Scheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueHttps("https");

  static Scheme fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "https" => .valueHttps,
    _ => throw ArgumentError('Unknown Scheme value: $value'),
  };
}
