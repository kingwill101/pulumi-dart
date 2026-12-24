// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getObjectSignedUrl.
class const GetObjectSignedUrlResult({
  final String? bucket,
  final String? contentMd5,
  final String? contentType,
  final String? credentials,
  final String? duration,
  final Map<String, String>? extensionHeaders,
  final String? httpMethod,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? path,

  /// The signed URL that can be used to access the storage object without authentication.
  final String? signedUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'credentials': ?credentials,
      'duration': ?duration,
      'extensionHeaders': ?extensionHeaders,
      'httpMethod': ?httpMethod,
      'id': ?id,
      'path': ?path,
      'signedUrl': ?signedUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      contentMd5: pulumi.decodeOptional(map['contentMd5'], pulumi.decodeString),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptional(
        map['credentials'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      extensionHeaders: pulumi.decodeOptional(
        map['extensionHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptional(map['httpMethod'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      signedUrl: pulumi.decodeOptional(map['signedUrl'], pulumi.decodeString),
    );
  }
}
