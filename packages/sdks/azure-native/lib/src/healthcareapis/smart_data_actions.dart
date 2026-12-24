import 'package:pulumi/pulumi.dart' as pulumi;

/// The Data Actions that can be enabled for a Smart Identity Provider Application.
enum SmartDataActions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRead("Read");

  static SmartDataActions fromValue(String value) => switch (value) {
    "Read" => .valueRead,
    _ => throw ArgumentError('Unknown SmartDataActions value: $value'),
  };
}
