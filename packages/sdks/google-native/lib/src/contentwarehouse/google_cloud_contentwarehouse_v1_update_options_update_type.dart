import 'package:pulumi/pulumi.dart' as pulumi;

/// Type for update.
enum GoogleCloudContentwarehouseV1UpdateOptionsUpdateType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  updateTypeUnspecified("UPDATE_TYPE_UNSPECIFIED"),
  updateTypeReplace("UPDATE_TYPE_REPLACE"),
  updateTypeMerge("UPDATE_TYPE_MERGE"),
  updateTypeInsertPropertiesByNames("UPDATE_TYPE_INSERT_PROPERTIES_BY_NAMES"),
  updateTypeReplacePropertiesByNames("UPDATE_TYPE_REPLACE_PROPERTIES_BY_NAMES"),
  updateTypeDeletePropertiesByNames("UPDATE_TYPE_DELETE_PROPERTIES_BY_NAMES"),
  updateTypeMergeAndReplaceOrInsertPropertiesByNames(
    "UPDATE_TYPE_MERGE_AND_REPLACE_OR_INSERT_PROPERTIES_BY_NAMES",
  );

  static GoogleCloudContentwarehouseV1UpdateOptionsUpdateType fromValue(
    String value,
  ) => switch (value) {
    "UPDATE_TYPE_UNSPECIFIED" => .updateTypeUnspecified,
    "UPDATE_TYPE_REPLACE" => .updateTypeReplace,
    "UPDATE_TYPE_MERGE" => .updateTypeMerge,
    "UPDATE_TYPE_INSERT_PROPERTIES_BY_NAMES" =>
      .updateTypeInsertPropertiesByNames,
    "UPDATE_TYPE_REPLACE_PROPERTIES_BY_NAMES" =>
      .updateTypeReplacePropertiesByNames,
    "UPDATE_TYPE_DELETE_PROPERTIES_BY_NAMES" =>
      .updateTypeDeletePropertiesByNames,
    "UPDATE_TYPE_MERGE_AND_REPLACE_OR_INSERT_PROPERTIES_BY_NAMES" =>
      .updateTypeMergeAndReplaceOrInsertPropertiesByNames,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContentwarehouseV1UpdateOptionsUpdateType value: $value',
    ),
  };
}
