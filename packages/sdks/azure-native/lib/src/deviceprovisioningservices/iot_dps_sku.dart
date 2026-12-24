import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku name.
enum IotDpsSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueS1("S1");

  static IotDpsSku fromValue(String value) => switch (value) {
    "S1" => .valueS1,
    _ => throw ArgumentError('Unknown IotDpsSku value: $value'),
  };
}
