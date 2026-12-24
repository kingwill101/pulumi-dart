import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Additional transformation that can be done on the source entity name before it is being used by the new_name_pattern, for example lower case. If no transformation is desired, use NO_TRANSFORMATION
enum MultiEntityRenameSourceNameTransformation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  entityNameTransformationUnspecified("ENTITY_NAME_TRANSFORMATION_UNSPECIFIED"),
  entityNameTransformationNoTransformation(
    "ENTITY_NAME_TRANSFORMATION_NO_TRANSFORMATION",
  ),
  entityNameTransformationLowerCase("ENTITY_NAME_TRANSFORMATION_LOWER_CASE"),
  entityNameTransformationUpperCase("ENTITY_NAME_TRANSFORMATION_UPPER_CASE"),
  entityNameTransformationCapitalizedCase(
    "ENTITY_NAME_TRANSFORMATION_CAPITALIZED_CASE",
  );

  static MultiEntityRenameSourceNameTransformation fromValue(String value) =>
      switch (value) {
        "ENTITY_NAME_TRANSFORMATION_UNSPECIFIED" =>
          .entityNameTransformationUnspecified,
        "ENTITY_NAME_TRANSFORMATION_NO_TRANSFORMATION" =>
          .entityNameTransformationNoTransformation,
        "ENTITY_NAME_TRANSFORMATION_LOWER_CASE" =>
          .entityNameTransformationLowerCase,
        "ENTITY_NAME_TRANSFORMATION_UPPER_CASE" =>
          .entityNameTransformationUpperCase,
        "ENTITY_NAME_TRANSFORMATION_CAPITALIZED_CASE" =>
          .entityNameTransformationCapitalizedCase,
        _ => throw ArgumentError(
          'Unknown MultiEntityRenameSourceNameTransformation value: $value',
        ),
      };
}
