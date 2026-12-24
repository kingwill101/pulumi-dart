import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag if global mesh is supported.
enum IsGlobal(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("False"),
  valueTrue("True");

  static IsGlobal fromValue(String value) => switch (value) {
    "False" => .valueFalse,
    "True" => .valueTrue,
    _ => throw ArgumentError('Unknown IsGlobal value: $value'),
  };
}
