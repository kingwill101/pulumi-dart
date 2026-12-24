// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a transform executed as part of an execution stage.
class const ComponentTransform({
  /// Dataflow service generated name for this source.
  final pulumi.Input<String?>? name,

  /// User name for the original user transform with which this transform is most closely associated.
  final pulumi.Input<String?>? originalTransform,

  /// Human-readable name for this transform; may be user or system generated.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'originalTransform': ?originalTransform,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originalTransform: pulumi.decodeOptionalInput(
        map['originalTransform'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
