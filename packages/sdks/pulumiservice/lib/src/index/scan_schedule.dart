import 'package:pulumi/pulumi.dart' as pulumi;

enum ScanSchedule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  value12h("12h"),
  daily("daily");

  static ScanSchedule fromValue(String value) => switch (value) {
    "none" => .none,
    "12h" => .value12h,
    "daily" => .daily,
    _ => throw ArgumentError('Unknown ScanSchedule value: $value'),
  };
}
