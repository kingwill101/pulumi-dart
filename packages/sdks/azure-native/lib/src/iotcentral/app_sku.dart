import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU.
enum AppSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueST0("ST0"),
  valueST1("ST1"),
  valueST2("ST2");

  static AppSku fromValue(String value) => switch (value) {
    "ST0" => .valueST0,
    "ST1" => .valueST1,
    "ST2" => .valueST2,
    _ => throw ArgumentError('Unknown AppSku value: $value'),
  };
}
