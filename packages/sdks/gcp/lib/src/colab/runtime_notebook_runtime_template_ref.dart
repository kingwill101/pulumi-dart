// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuntimeNotebookRuntimeTemplateRef({
  /// The resource name of the NotebookRuntimeTemplate based on which a NotebookRuntime will be created.
  required final pulumi.Input<String> notebookRuntimeTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notebookRuntimeTemplate': notebookRuntimeTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notebookRuntimeTemplate: pulumi.decodeInput(
        map['notebookRuntimeTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
