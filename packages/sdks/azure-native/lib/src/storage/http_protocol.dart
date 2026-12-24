import 'package:pulumi/pulumi.dart' as pulumi;

/// The protocol permitted for a request made with the account SAS.
enum HttpProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttpsHttp("https,http"),
  valueHttps("https");

  static HttpProtocol fromValue(String value) => switch (value) {
    "https,http" => .valueHttpsHttp,
    "https" => .valueHttps,
    _ => throw ArgumentError('Unknown HttpProtocol value: $value'),
  };
}
