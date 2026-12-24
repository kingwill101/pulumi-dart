// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_security_action_condition_config.dart';
import 'google_cloud_apigee_v1_security_action_deny.dart';
import 'google_cloud_apigee_v1_security_action_flag.dart';
import 'security_action_state.dart';

/// {@template pulumi_apigee_v1_security_action_args_doc}
/// The set of arguments for SecurityAction.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_security_action_args_doc}
class const SecurityActionArgs({
  /// Allow a request through if it matches this SecurityAction.
  final pulumi.Input<Map<String, dynamic>?>? allow,

  /// A valid SecurityAction must contain at least one condition.
  required final pulumi.Input<GoogleCloudApigeeV1SecurityActionConditionConfig>
  conditionConfig,

  /// Deny a request through if it matches this SecurityAction.
  final pulumi.Input<GoogleCloudApigeeV1SecurityActionDeny?>? deny,

  /// Optional. An optional user provided description of the SecurityAction.
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> environmentId,

  /// The expiration for this SecurityAction.
  final pulumi.Input<String?>? expireTime,

  /// Flag a request through if it matches this SecurityAction.
  final pulumi.Input<GoogleCloudApigeeV1SecurityActionFlag?>? flag,

  /// Immutable. This field is ignored during creation as per AIP-133. Please set the `security_action_id` field in the CreateSecurityActionRequest when creating a new SecurityAction. Format: organizations/{org}/environments/{env}/securityActions/{security_action}
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Required. The ID to use for the SecurityAction, which will become the final component of the action's resource name. This value should be 0-61 characters, and valid format is (^[a-z]([a-z0-9-]{​0,61}[a-z0-9])?$).
  required final pulumi.Input<String> securityActionId,

  /// Only an ENABLED SecurityAction is enforced. An ENABLED SecurityAction past its expiration time will not be enforced.
  required final pulumi.Input<SecurityActionState> state,

  /// Input only. The TTL for this SecurityAction.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': ?allow,
      'conditionConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1SecurityActionConditionConfig,
            Map<String, dynamic>
          >(conditionConfig, (value) => value.toMap()),
      'deny':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1SecurityActionDeny,
            Map<String, dynamic>
          >(deny, (value) => value.toMap()),
      'description': ?description,
      'environmentId': environmentId,
      'expireTime': ?expireTime,
      'flag':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1SecurityActionFlag,
            Map<String, dynamic>
          >(flag, (value) => value.toMap()),
      'name': ?name,
      'organizationId': organizationId,
      'securityActionId': securityActionId,
      'state': pulumi.Input.mapInputValue<SecurityActionState, String>(
        state,
        (value) => value.wireValue,
      ),
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalInput(
        map['allow'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      conditionConfig: pulumi.decodeObjectInput(
        map['conditionConfig'],
        GoogleCloudApigeeV1SecurityActionConditionConfig.fromMap,
      ),
      deny: pulumi.decodeOptionalObjectInput(
        map['deny'],
        GoogleCloudApigeeV1SecurityActionDeny.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      flag: pulumi.decodeOptionalObjectInput(
        map['flag'],
        GoogleCloudApigeeV1SecurityActionFlag.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      securityActionId: pulumi.decodeInput(
        map['securityActionId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumInput(
        map['state'],
        SecurityActionState.fromValue,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
