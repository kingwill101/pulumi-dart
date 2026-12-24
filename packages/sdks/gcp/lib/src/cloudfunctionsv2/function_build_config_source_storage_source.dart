// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionBuildConfigSourceStorageSource({
  /// Google Cloud Storage bucket containing the source
  final pulumi.Input<String?>? bucket,

  /// Google Cloud Storage generation for the object. If the generation
  /// is omitted, the latest generation will be used.
  final pulumi.Input<int?>? generation,

  /// Google Cloud Storage object containing the source.
  final pulumi.Input<String?>? object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'generation': ?generation,
      'object': ?object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
    );
  }
}
