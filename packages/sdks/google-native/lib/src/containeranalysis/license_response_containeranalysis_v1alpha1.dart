// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// License information.
class const LicenseResponseContaineranalysisV1alpha1({
  /// Comments
  required final pulumi.Input<String> comments,

  /// Often a single license can be used to represent the licensing terms. Sometimes it is necessary to include a choice of one or more licenses or some combination of license identifiers. Examples: "LGPL-2.1-only OR MIT", "LGPL-2.1-only AND MIT", "GPL-2.0-or-later WITH Bison-exception-2.2".
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comments': comments, 'expression': expression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comments: pulumi.decodeInput(map['comments'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
