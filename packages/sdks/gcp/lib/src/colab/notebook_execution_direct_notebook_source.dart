// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookExecutionDirectNotebookSource({
  /// The base64-encoded contents of the input notebook file.
  required final pulumi.Input<String> content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
    );
  }
}
