import 'package:pulumi/pulumi.dart' as pulumi;

/// Flag if need to remove current existing peerings.
enum DeleteExistingPeering(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("False"),
  valueTrue("True");

  static DeleteExistingPeering fromValue(String value) => switch (value) {
    "False" => .valueFalse,
    "True" => .valueTrue,
    _ => throw ArgumentError('Unknown DeleteExistingPeering value: $value'),
  };
}
