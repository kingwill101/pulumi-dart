// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobPutMetadata({
  /// Cache-Control directive to specify caching behavior of object data. If omitted and object is accessible to all anonymous users, the default will be public, max-age=3600
  final pulumi.Input<String?>? cacheControl,

  /// Content-Disposition of the object data.
  final pulumi.Input<String?>? contentDisposition,

  /// Content Encoding of the object data.
  final pulumi.Input<String?>? contentEncoding,

  /// Content-Language of the object data.
  final pulumi.Input<String?>? contentLanguage,

  /// Content-Type of the object data.
  final pulumi.Input<String?>? contentType,

  /// User-provided metadata, in key/value pairs.
  final pulumi.Input<Map<String, String>?>? customMetadata,

  /// Updates the objects fixed custom time metadata.
  final pulumi.Input<String?>? customTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheControl': ?cacheControl,
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLanguage': ?contentLanguage,
      'contentType': ?contentType,
      'customMetadata': ?customMetadata,
      'customTime': ?customTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheControl: pulumi.decodeOptionalInput(
        map['cacheControl'],
        pulumi.decodeString,
      ),
      contentDisposition: pulumi.decodeOptionalInput(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptionalInput(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLanguage: pulumi.decodeOptionalInput(
        map['contentLanguage'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      customMetadata: pulumi.decodeOptionalInput(
        map['customMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customTime: pulumi.decodeOptionalInput(
        map['customTime'],
        pulumi.decodeString,
      ),
    );
  }
}
