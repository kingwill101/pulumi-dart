// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSdk.
class const GetSdkResult({
  /// SDK as a string.
  final String? body,

  /// Content-disposition header value in the HTTP response.
  final String? contentDisposition,

  /// Content-type header value in the HTTP response.
  final String? contentType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? parameters,
  final String? region,
  final String? restApiId,
  final String? sdkType,
  final String? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'contentDisposition': ?contentDisposition,
      'contentType': ?contentType,
      'id': ?id,
      'parameters': ?parameters,
      'region': ?region,
      'restApiId': ?restApiId,
      'sdkType': ?sdkType,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      contentDisposition: pulumi.decodeOptional(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeOptional(map['restApiId'], pulumi.decodeString),
      sdkType: pulumi.decodeOptional(map['sdkType'], pulumi.decodeString),
      stageName: pulumi.decodeOptional(map['stageName'], pulumi.decodeString),
    );
  }
}
