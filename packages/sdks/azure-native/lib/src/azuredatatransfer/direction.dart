import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of data movement
enum Direction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSend("Send"),
  valueReceive("Receive");

  static Direction fromValue(String value) => switch (value) {
    "Send" => .valueSend,
    "Receive" => .valueReceive,
    _ => throw ArgumentError('Unknown Direction value: $value'),
  };
}
