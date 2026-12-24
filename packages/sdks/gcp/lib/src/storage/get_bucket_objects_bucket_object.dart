// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketObjectsBucketObject({
  /// [Content-Type](https://tools.ietf.org/html/rfc7231#section-3.1.1.5) of the object data.
  required final pulumi.Input<String> contentType,

  /// A url reference to download this object.
  required final pulumi.Input<String> mediaLink,

  /// The name of the object.
  required final pulumi.Input<String> name,

  /// A url reference to this object.
  required final pulumi.Input<String> selfLink,

  /// The [StorageClass](https://cloud.google.com/storage/docs/storage-classes) of the bucket object.
  required final pulumi.Input<String> storageClass,

  /// The modification time of the object metadata in RFC 3339 format.
  required final pulumi.Input<String> updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'mediaLink': mediaLink,
      'name': name,
      'selfLink': selfLink,
      'storageClass': storageClass,
      'updated': updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      mediaLink: pulumi.decodeInput(map['mediaLink'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeInput(map['updated'], pulumi.decodeString),
    );
  }
}
