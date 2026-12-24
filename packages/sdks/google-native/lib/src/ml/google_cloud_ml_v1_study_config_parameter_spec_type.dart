import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the parameter.
enum GoogleCloudMlV1StudyConfigParameterSpecType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  parameterTypeUnspecified("PARAMETER_TYPE_UNSPECIFIED"),
  double_("DOUBLE"),
  integer("INTEGER"),
  categorical("CATEGORICAL"),
  discrete("DISCRETE");

  static GoogleCloudMlV1StudyConfigParameterSpecType fromValue(String value) =>
      switch (value) {
        "PARAMETER_TYPE_UNSPECIFIED" => .parameterTypeUnspecified,
        "DOUBLE" => .double_,
        "INTEGER" => .integer,
        "CATEGORICAL" => .categorical,
        "DISCRETE" => .discrete,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1StudyConfigParameterSpecType value: $value',
        ),
      };
}
