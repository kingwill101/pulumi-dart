import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The machine learning task type of the monitored model.
enum ModelTaskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  classification("Classification"),
  regression("Regression");

  static ModelTaskType fromValue(String value) => switch (value) {
    "Classification" => .classification,
    "Regression" => .regression,
    _ => throw ArgumentError('Unknown ModelTaskType value: $value'),
  };
}
