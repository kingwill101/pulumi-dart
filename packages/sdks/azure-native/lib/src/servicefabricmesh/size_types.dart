import 'package:pulumi/pulumi.dart' as pulumi;

/// Volume size
enum SizeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSmall("Small"),
  valueMedium("Medium"),
  valueLarge("Large");

  static SizeTypes fromValue(String value) => switch (value) {
    "Small" => .valueSmall,
    "Medium" => .valueMedium,
    "Large" => .valueLarge,
    _ => throw ArgumentError('Unknown SizeTypes value: $value'),
  };
}
