import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration to use NNI for Infrastructure Management. Example: True/False.
enum IsManagementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static IsManagementType fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown IsManagementType value: $value'),
  };
}
