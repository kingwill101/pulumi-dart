// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionFirelensConfiguration({
  final pulumi.Input<dynamic>? options,
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'options': ?options, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalInput(map['options'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
