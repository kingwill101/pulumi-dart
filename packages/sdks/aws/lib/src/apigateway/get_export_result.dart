// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExport.
class const GetExportResult({
  final String? accepts,

  /// API Spec.
  final String? body,

  /// Content-disposition header value in the HTTP response.
  final String? contentDisposition,

  /// Content-type header value in the HTTP response.
  final String? contentType,
  final String? exportType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? parameters,
  final String? region,
  final String? restApiId,
  final String? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepts': ?accepts,
      'body': ?body,
      'contentDisposition': ?contentDisposition,
      'contentType': ?contentType,
      'exportType': ?exportType,
      'id': ?id,
      'parameters': ?parameters,
      'region': ?region,
      'restApiId': ?restApiId,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepts: pulumi.decodeOptional(map['accepts'], pulumi.decodeString),
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      contentDisposition: pulumi.decodeOptional(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      exportType: pulumi.decodeOptional(map['exportType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeOptional(map['restApiId'], pulumi.decodeString),
      stageName: pulumi.decodeOptional(map['stageName'], pulumi.decodeString),
    );
  }
}
