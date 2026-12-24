import 'package:pulumi/pulumi.dart' as pulumi;

enum ConditionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueProperty("Property"),
  valuePropertyArray("PropertyArray"),
  valuePropertyChanged("PropertyChanged"),
  valuePropertyArrayChanged("PropertyArrayChanged"),
  valueBoolean("Boolean");

  static ConditionType fromValue(String value) => switch (value) {
    "Property" => .valueProperty,
    "PropertyArray" => .valuePropertyArray,
    "PropertyChanged" => .valuePropertyChanged,
    "PropertyArrayChanged" => .valuePropertyArrayChanged,
    "Boolean" => .valueBoolean,
    _ => throw ArgumentError('Unknown ConditionType value: $value'),
  };
}
