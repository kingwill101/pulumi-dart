// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_role_last_used.dart';

/// Result data returned by getRole.
class const GetRoleResult({
  /// ARN of the role.
  final String? arn,

  /// Policy document associated with the role.
  final String? assumeRolePolicy,

  /// Creation date of the role in RFC 3339 format.
  final String? createDate,

  /// Description for the role.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Maximum session duration.
  final int? maxSessionDuration,
  final String? name,

  /// Path to the role.
  final String? path,

  /// The ARN of the policy that is used to set the permissions boundary for the role.
  final String? permissionsBoundary,

  /// Contains information about the last time that an IAM role was used. See `roleLastUsed` for details.
  final List<GetRoleRoleLastUsed>? roleLastUseds,

  /// Tags attached to the role.
  final Map<String, String>? tags,

  /// Stable and unique string identifying the role.
  final String? uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assumeRolePolicy': ?assumeRolePolicy,
      'createDate': ?createDate,
      'description': ?description,
      'id': ?id,
      'maxSessionDuration': ?maxSessionDuration,
      'name': ?name,
      'path': ?path,
      'permissionsBoundary': ?permissionsBoundary,
      'roleLastUseds': ?switch (roleLastUseds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRoleRoleLastUsed, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'uniqueId': ?uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      assumeRolePolicy: pulumi.decodeOptional(
        map['assumeRolePolicy'],
        pulumi.decodeString,
      ),
      createDate: pulumi.decodeOptional(map['createDate'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxSessionDuration: pulumi.decodeOptional(
        map['maxSessionDuration'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      permissionsBoundary: pulumi.decodeOptional(
        map['permissionsBoundary'],
        pulumi.decodeString,
      ),
      roleLastUseds: pulumi.decodeOptional(
        map['roleLastUseds'],
        (value) => pulumi.decodeObjectList(value, GetRoleRoleLastUsed.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
    );
  }
}
