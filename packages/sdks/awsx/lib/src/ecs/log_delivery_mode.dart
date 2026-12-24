import 'package:pulumi/pulumi.dart' as pulumi;

enum LogDeliveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bLOCKING("blocking"),
  nONBLOCKING("non-blocking");

  static LogDeliveryMode fromValue(String value) => switch (value) {
    "blocking" => .bLOCKING,
    "non-blocking" => .nONBLOCKING,
    _ => throw ArgumentError('Unknown LogDeliveryMode value: $value'),
  };
}
