// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of an input or output of an execution stage.
class const StageSource({
  /// Dataflow service generated name for this source.
  final pulumi.Input<String?>? name,

  /// User name for the original user transform or collection with which this source is most closely associated.
  final pulumi.Input<String?>? originalTransformOrCollection,

  /// Size of the source, if measurable.
  final pulumi.Input<String?>? sizeBytes,

  /// Human-readable name for this source; may be user or system generated.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'originalTransformOrCollection': ?originalTransformOrCollection,
      'sizeBytes': ?sizeBytes,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originalTransformOrCollection: pulumi.decodeOptionalInput(
        map['originalTransformOrCollection'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeOptionalInput(
        map['sizeBytes'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
