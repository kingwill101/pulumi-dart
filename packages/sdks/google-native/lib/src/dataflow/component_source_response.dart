// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of an interstitial value between transforms in an execution stage.
class const ComponentSourceResponse({
  /// Dataflow service generated name for this source.
  required final pulumi.Input<String> name,

  /// User name for the original user transform or collection with which this source is most closely associated.
  required final pulumi.Input<String> originalTransformOrCollection,

  /// Human-readable name for this transform; may be user or system generated.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'originalTransformOrCollection': originalTransformOrCollection,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      originalTransformOrCollection: pulumi.decodeInput(
        map['originalTransformOrCollection'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
