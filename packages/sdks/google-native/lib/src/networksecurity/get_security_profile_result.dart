// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'threat_prevention_profile_response.dart';

/// Result data returned by getSecurityProfile.
class const GetSecurityProfileResult({
  /// Resource creation timestamp.
  final String? createTime,

  /// Optional. An optional description of the profile. Max length 512 characters.
  final String? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. Labels as key value pairs.
  final Map<String, String>? labels,

  /// Immutable. Identifier. Name of the SecurityProfile resource. It matches pattern `projects|organizations/*/locations/{location}/securityProfiles/{security_profile}`.
  final String? name,

  /// The threat prevention configuration for the SecurityProfile.
  final ThreatPreventionProfileResponse? threatPreventionProfile,

  /// Immutable. The single ProfileType that the SecurityProfile resource configures.
  final String? type,

  /// Last resource update timestamp.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'threatPreventionProfile': ?threatPreventionProfile?.toMap(),
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      threatPreventionProfile: pulumi.decodeNullableObject(
        map['threatPreventionProfile'],
        ThreatPreventionProfileResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
