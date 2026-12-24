import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the visibility of the configuration. The default value is 'Custom'
enum Visibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  custom("Custom"),
  public("Public");

  static Visibility fromValue(String value) => switch (value) {
    "Custom" => .custom,
    "Public" => .public,
    _ => throw ArgumentError('Unknown Visibility value: $value'),
  };
}
