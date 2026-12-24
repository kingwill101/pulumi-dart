import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of provenance operation.
enum GoogleCloudDocumentaiV1DocumentProvenanceType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  operationTypeUnspecified("OPERATION_TYPE_UNSPECIFIED"),
  add("ADD"),
  remove("REMOVE"),
  update("UPDATE"),
  replace("REPLACE"),
  evalRequested("EVAL_REQUESTED"),
  evalApproved("EVAL_APPROVED"),
  evalSkipped("EVAL_SKIPPED");

  static GoogleCloudDocumentaiV1DocumentProvenanceType fromValue(
    String value,
  ) => switch (value) {
    "OPERATION_TYPE_UNSPECIFIED" => .operationTypeUnspecified,
    "ADD" => .add,
    "REMOVE" => .remove,
    "UPDATE" => .update,
    "REPLACE" => .replace,
    "EVAL_REQUESTED" => .evalRequested,
    "EVAL_APPROVED" => .evalApproved,
    "EVAL_SKIPPED" => .evalSkipped,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDocumentaiV1DocumentProvenanceType value: $value',
    ),
  };
}
