// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerBuildSourceStorageSource({
  /// Google Cloud Storage bucket containing the source.
  required final pulumi.Input<String> bucket,

  /// Google Cloud Storage generation for the object.
  /// If the generation is omitted, the latest generation will be used
  final pulumi.Input<String?>? generation,

  /// Google Cloud Storage object containing the source.
  /// This object must be a gzipped archive file (.tar.gz) containing source to build.
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'generation': ?generation,
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
