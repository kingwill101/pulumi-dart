// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitKindDependency({
  /// An alias for the dependency. Used for input variable mapping.
  required final pulumi.Input<String> alias,

  /// The unit kind of the dependency.
  required final pulumi.Input<String> unitKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alias': alias, 'unitKind': unitKind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      unitKind: pulumi.decodeInput(map['unitKind'], pulumi.decodeString),
    );
  }
}
