// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TokenValidationRulesPosition({
  /// Move rule to after rule with this ID.
  final pulumi.Input<String?>? after,

  /// Move rule to before rule with this ID.
  final pulumi.Input<String?>? before,

  /// Move rule to this position
  final pulumi.Input<int?>? index,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'after': ?after,
      'before': ?before,
      'index': ?index,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      after: pulumi.decodeOptionalInput(map['after'], pulumi.decodeString),
      before: pulumi.decodeOptionalInput(map['before'], pulumi.decodeString),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeInt),
    );
  }
}
