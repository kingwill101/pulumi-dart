// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResource.
class const GetResourceResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identifier,

  /// JSON string matching the CloudFormation resource type schema with current configuration.
  final String? properties,
  final String? region,
  final String? roleArn,
  final String? typeName,
  final String? typeVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identifier': ?identifier,
      'properties': ?properties,
      'region': ?region,
      'roleArn': ?roleArn,
      'typeName': ?typeName,
      'typeVersionId': ?typeVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      typeName: pulumi.decodeOptional(map['typeName'], pulumi.decodeString),
      typeVersionId: pulumi.decodeOptional(
        map['typeVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
