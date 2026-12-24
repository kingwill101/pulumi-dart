// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DiagnosticResponseDeploymentmanagerV2beta({
  /// JsonPath expression on the resource that if non empty, indicates that this field needs to be extracted as a diagnostic.
  required final pulumi.Input<String> field,

  /// Level to record this diagnostic.
  required final pulumi.Input<String> level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': field, 'level': level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
    );
  }
}
