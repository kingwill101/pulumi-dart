// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_security_action_condition_config_response.dart';
import 'google_cloud_apigee_v1_security_action_deny_response.dart';
import 'google_cloud_apigee_v1_security_action_flag_response.dart';

/// Result data returned by getSecurityAction.
class const GetSecurityActionResult({
  /// Allow a request through if it matches this SecurityAction.
  final Map<String, dynamic>? allow,

  /// A valid SecurityAction must contain at least one condition.
  final GoogleCloudApigeeV1SecurityActionConditionConfigResponse?
  conditionConfig,

  /// The create time for this SecurityAction.
  final String? createTime,

  /// Deny a request through if it matches this SecurityAction.
  final GoogleCloudApigeeV1SecurityActionDenyResponse? deny,

  /// Optional. An optional user provided description of the SecurityAction.
  final String? description,

  /// The expiration for this SecurityAction.
  final String? expireTime,

  /// Flag a request through if it matches this SecurityAction.
  final GoogleCloudApigeeV1SecurityActionFlagResponse? flag,

  /// Immutable. This field is ignored during creation as per AIP-133. Please set the `security_action_id` field in the CreateSecurityActionRequest when creating a new SecurityAction. Format: organizations/{org}/environments/{env}/securityActions/{security_action}
  final String? name,

  /// Only an ENABLED SecurityAction is enforced. An ENABLED SecurityAction past its expiration time will not be enforced.
  final String? state,

  /// Input only. The TTL for this SecurityAction.
  final String? ttl,

  /// The update time for this SecurityAction. This reflects when this SecurityAction changed states.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': ?allow,
      'conditionConfig': ?conditionConfig?.toMap(),
      'createTime': ?createTime,
      'deny': ?deny?.toMap(),
      'description': ?description,
      'expireTime': ?expireTime,
      'flag': ?flag?.toMap(),
      'name': ?name,
      'state': ?state,
      'ttl': ?ttl,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptional(
        map['allow'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      conditionConfig: pulumi.decodeNullableObject(
        map['conditionConfig'],
        GoogleCloudApigeeV1SecurityActionConditionConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deny: pulumi.decodeNullableObject(
        map['deny'],
        GoogleCloudApigeeV1SecurityActionDenyResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      flag: pulumi.decodeNullableObject(
        map['flag'],
        GoogleCloudApigeeV1SecurityActionFlagResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
