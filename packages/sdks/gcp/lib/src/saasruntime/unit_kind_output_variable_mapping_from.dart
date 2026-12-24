// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitKindOutputVariableMappingFrom({
  /// Alias of the dependency that the outputVariable will pass its value to
  required final pulumi.Input<String> dependency,

  /// Name of the outputVariable on the dependency
  required final pulumi.Input<String> outputVariable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependency': dependency,
      'outputVariable': outputVariable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependency: pulumi.decodeInput(map['dependency'], pulumi.decodeString),
      outputVariable: pulumi.decodeInput(
        map['outputVariable'],
        pulumi.decodeString,
      ),
    );
  }
}
