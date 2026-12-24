// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FormTypeImport({
  /// Name of the form type. Must be the name of the structure in smithy document.
  required final pulumi.Input<String> name,

  /// Revision of the Form Type.
  required final pulumi.Input<String> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'revision': revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
    );
  }
}
