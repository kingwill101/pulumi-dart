import 'package:pulumi/pulumi.dart' as pulumi;

/// Backend communication protocol. Required when backend type is 'Single'.
enum BackendProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("http"),
  valueSoap("soap");

  static BackendProtocol fromValue(String value) => switch (value) {
    "http" => .valueHttp,
    "soap" => .valueSoap,
    _ => throw ArgumentError('Unknown BackendProtocol value: $value'),
  };
}
