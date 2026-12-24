import 'package:pulumi/pulumi.dart' as pulumi;

enum IntegrationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAws("aws"),
  valueAwsProxy("aws_proxy"),
  valueHttp("http"),
  valueHttpProxy("http_proxy"),
  valueMock("mock");

  static IntegrationType fromValue(String value) => switch (value) {
    "aws" => .valueAws,
    "aws_proxy" => .valueAwsProxy,
    "http" => .valueHttp,
    "http_proxy" => .valueHttpProxy,
    "mock" => .valueMock,
    _ => throw ArgumentError('Unknown IntegrationType value: $value'),
  };
}
