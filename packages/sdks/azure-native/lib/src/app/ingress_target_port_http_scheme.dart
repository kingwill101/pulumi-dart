import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether an http app listens on http or https
enum IngressTargetPortHttpScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueHttps("https");

  static IngressTargetPortHttpScheme fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "https" => .valueHttps,
    _ => throw ArgumentError(
      'Unknown IngressTargetPortHttpScheme value: $value',
    ),
  };
}
