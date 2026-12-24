import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol to use when redirecting requests. The default is the protocol that is used in the original request.
enum RedirectRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  http("http"),
  https("https");

  static RedirectRuleProtocol fromValue(String value) => switch (value) {
    "http" => .http,
    "https" => .https,
    _ => throw ArgumentError('Unknown RedirectRuleProtocol value: $value'),
  };
}
