import 'package:pulumi/pulumi.dart' as pulumi;

/// Modeling size controls the maximum supported input data size.
enum ModelingSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSmall("Small"),
  valueMedium("Medium"),
  valueLarge("Large");

  static ModelingSize fromValue(String value) => switch (value) {
    "Small" => .valueSmall,
    "Medium" => .valueMedium,
    "Large" => .valueLarge,
    _ => throw ArgumentError('Unknown ModelingSize value: $value'),
  };
}
