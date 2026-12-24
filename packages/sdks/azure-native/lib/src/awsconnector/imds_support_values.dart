import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ImdsSupportValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v20("v2.0");

  static ImdsSupportValues fromValue(String value) => switch (value) {
    "v2.0" => .v20,
    _ => throw ArgumentError('Unknown ImdsSupportValues value: $value'),
  };
}
