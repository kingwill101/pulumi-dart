// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFhir.
class const GetFhirHealthcareV1beta1Result({
  /// The HTTP Content-Type header value specifying the content type of the body.
  final String? contentType,

  /// The HTTP request/response body as raw binary.
  final String? data,

  /// Application specific response metadata. Must be set in the first response for streaming APIs.
  final List<Map<String, String>>? extensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'data': ?data,
      'extensions': ?extensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptional(map['data'], pulumi.decodeString),
      extensions: pulumi.decodeOptional(
        map['extensions'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
