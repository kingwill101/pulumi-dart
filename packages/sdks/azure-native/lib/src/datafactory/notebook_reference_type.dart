import 'package:pulumi/pulumi.dart' as pulumi;

/// Synapse notebook reference type.
enum NotebookReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notebookReference("NotebookReference");

  static NotebookReferenceType fromValue(String value) => switch (value) {
    "NotebookReference" => .notebookReference,
    _ => throw ArgumentError('Unknown NotebookReferenceType value: $value'),
  };
}
