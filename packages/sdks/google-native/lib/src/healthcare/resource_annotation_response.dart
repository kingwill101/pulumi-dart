// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource level annotation.
class const ResourceAnnotationResponse({
  /// A description of the annotation record.
  required final pulumi.Input<String> label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(label: pulumi.decodeInput(map['label'], pulumi.decodeString));
  }
}
