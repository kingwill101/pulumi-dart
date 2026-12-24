// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExport.
class const GetExportResult({
  final String? apiId,

  /// ID of the API.
  final String? body,
  final String? exportVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeExtensions,
  final String? outputType,
  final String? region,
  final String? specification,
  final String? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'body': ?body,
      'exportVersion': ?exportVersion,
      'id': ?id,
      'includeExtensions': ?includeExtensions,
      'outputType': ?outputType,
      'region': ?region,
      'specification': ?specification,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptional(map['apiId'], pulumi.decodeString),
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      exportVersion: pulumi.decodeOptional(
        map['exportVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeExtensions: pulumi.decodeOptional(
        map['includeExtensions'],
        pulumi.decodeBool,
      ),
      outputType: pulumi.decodeOptional(map['outputType'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      specification: pulumi.decodeOptional(
        map['specification'],
        pulumi.decodeString,
      ),
      stageName: pulumi.decodeOptional(map['stageName'], pulumi.decodeString),
    );
  }
}
