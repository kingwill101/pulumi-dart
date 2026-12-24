// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Notebook content.
class const GoogleCloudDataplexV1ContentNotebookResponse({
  /// Kernel Type of the notebook.
  required final pulumi.Input<String> kernelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kernelType': kernelType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kernelType: pulumi.decodeInput(map['kernelType'], pulumi.decodeString),
    );
  }
}
