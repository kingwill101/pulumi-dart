import 'package:pulumi/pulumi.dart' as pulumi;

enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueHttps("https"),
  valueWs("ws"),
  valueWss("wss");

  static Protocol fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "https" => .valueHttps,
    "ws" => .valueWs,
    "wss" => .valueWss,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}
