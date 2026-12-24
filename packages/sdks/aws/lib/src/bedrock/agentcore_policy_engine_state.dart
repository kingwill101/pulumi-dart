// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_policy_engine_timeouts.dart';

/// Input properties used for looking up and filtering AgentcorePolicyEngine resources.
class const AgentcorePolicyEngineState({
  /// Description of the policy engine.
  final pulumi.Input<String?>? description,

  /// ARN of the KMS key used to encrypt the policy engine. If not set, the policy engine is encrypted with an AWS owned key.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// Name of the policy engine. Must start with a letter and contain only letters, numbers, and underscores. Maximum length of 48 characters.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// ARN of the Policy Engine.
  final pulumi.Input<String?>? policyEngineArn,

  /// Unique identifier of the Policy Engine.
  final pulumi.Input<String?>? policyEngineId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcorePolicyEngineTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'encryptionKeyArn': ?encryptionKeyArn,
      'name': ?name,
      'policyEngineArn': ?policyEngineArn,
      'policyEngineId': ?policyEngineId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcorePolicyEngineTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyEngineArn: pulumi.decodeOptionalInput(
        map['policyEngineArn'],
        pulumi.decodeString,
      ),
      policyEngineId: pulumi.decodeOptionalInput(
        map['policyEngineId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcorePolicyEngineTimeouts.fromMap,
      ),
    );
  }
}
