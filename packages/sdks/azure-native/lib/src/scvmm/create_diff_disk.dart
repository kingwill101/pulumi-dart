import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets a value indicating diff disk.
enum CreateDiffDisk(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("false"),
  valueTrue("true");

  static CreateDiffDisk fromValue(String value) => switch (value) {
    "false" => .valueFalse,
    "true" => .valueTrue,
    _ => throw ArgumentError('Unknown CreateDiffDisk value: $value'),
  };
}
