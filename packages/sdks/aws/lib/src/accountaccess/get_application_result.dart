// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_identity_source.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  final String? arn,

  /// Date and time, in [RFC3339 format](https://datatracker.ietf.org/doc/html/rfc3339), when the Application was created.
  final String? createdAt,
  final String? identityCenterInstanceArn,

  /// Identity source for the application. Forces replacement when changed. See `identitySource` Block below.
  final List<GetApplicationIdentitySource>? identitySources,
  final String? region,

  /// Current lifecycle status. One of `CREATE_IN_PROGRESS`, `ACTIVE`, `DELETE_IN_PROGRESS`, `CREATE_FAILED`, `DELETE_FAILED`.
  final String? status,

  /// Map of tags assigned to the Application.
  final Map<String, String>? tags,

  /// Internal tenant identifier returned by the service.
  final String? tenantId,

  /// Date and time, in [RFC3339 format](https://datatracker.ietf.org/doc/html/rfc3339), when the Application was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'identityCenterInstanceArn': ?identityCenterInstanceArn,
      'identitySources': ?switch (identitySources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationIdentitySource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tenantId': ?tenantId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      identityCenterInstanceArn: pulumi.decodeOptional(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      identitySources: pulumi.decodeOptional(
        map['identitySources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationIdentitySource.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
