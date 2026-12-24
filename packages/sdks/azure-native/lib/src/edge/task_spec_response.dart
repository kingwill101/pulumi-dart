// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Task Spec
class const TaskSpecResponse({
  /// Name of Task
  required final pulumi.Input<String> name,

  /// Task specification
  required final pulumi.Input<dynamic> specification,

  /// Target ARM id
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'specification': specification,
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      specification: pulumi.decodeInput(map['specification'], (value) => value),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
