import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Immutable. The type of the notebook runtime template.
enum NotebookRuntimeTemplateNotebookRuntimeType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  notebookRuntimeTypeUnspecified("NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED"),
  userDefined("USER_DEFINED"),
  oneClick("ONE_CLICK");

  static NotebookRuntimeTemplateNotebookRuntimeType fromValue(String value) =>
      switch (value) {
        "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED" => .notebookRuntimeTypeUnspecified,
        "USER_DEFINED" => .userDefined,
        "ONE_CLICK" => .oneClick,
        _ => throw ArgumentError(
          'Unknown NotebookRuntimeTemplateNotebookRuntimeType value: $value',
        ),
      };
}
