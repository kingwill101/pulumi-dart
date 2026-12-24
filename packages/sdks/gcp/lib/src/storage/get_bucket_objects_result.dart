// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_objects_bucket_object.dart';

/// Result data returned by getBucketObjects.
class const GetBucketObjectsResult({
  final String? bucket,

  /// A list of retrieved objects contained in the provided GCS bucket. Structure is defined below.
  final List<GetBucketObjectsBucketObject>? bucketObjects,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? matchGlob,
  final String? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'bucketObjects': ?switch (bucketObjects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketObjectsBucketObject,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'matchGlob': ?matchGlob,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      bucketObjects: pulumi.decodeOptional(
        map['bucketObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectsBucketObject.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchGlob: pulumi.decodeOptional(map['matchGlob'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
    );
  }
}
