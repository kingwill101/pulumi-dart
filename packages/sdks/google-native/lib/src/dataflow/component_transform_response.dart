// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a transform executed as part of an execution stage.
class const ComponentTransformResponse({
  /// Dataflow service generated name for this source.
  required final pulumi.Input<String> name,

  /// User name for the original user transform with which this transform is most closely associated.
  required final pulumi.Input<String> originalTransform,

  /// Human-readable name for this transform; may be user or system generated.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'originalTransform': originalTransform,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      originalTransform: pulumi.decodeInput(
        map['originalTransform'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
