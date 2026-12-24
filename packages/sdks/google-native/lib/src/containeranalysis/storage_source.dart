// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// StorageSource describes the location of the source in an archive file in Google Cloud Storage.
class const StorageSource({
  /// Google Cloud Storage bucket containing source (see [Bucket Name Requirements] (https://cloud.google.com/storage/docs/bucket-naming#requirements)).
  final pulumi.Input<String?>? bucket,

  /// Google Cloud Storage generation for the object.
  final pulumi.Input<String?>? generation,

  /// Google Cloud Storage object containing source.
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
        pulumi.decodeString,
      ),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
    );
  }
}
