// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_encryption_configuration.dart';

/// Input properties used for looking up and filtering Space resources.
class const SpaceState({
  /// ARN of the IAM role used by AgentCore online evaluation. Changing this forces a new resource.
  final pulumi.Input<String?>? agentCoreEvaluationRoleArn,

  /// ARN of the IAM role CloudWatch Omni assumes to access data. Must be in the same account as the space. Changing this forces a new resource.
  final pulumi.Input<String?>? dataAccessRoleArn,

  /// ARN of the domain the space belongs to.
  final pulumi.Input<String?>? domainArn,

  /// ID of the CloudWatch Omni domain the space belongs to. Changing this forces a new resource.
  final pulumi.Input<String?>? domainId,

  /// Encryption of the space's data at rest. Omit for AWS owned encryption. See below.
  final pulumi.Input<SpaceEncryptionConfiguration?>? encryptionConfiguration,

  /// Name of the space. Must be 3-64 characters of lowercase letters, numbers and hyphens, must begin and end with a letter or number, and cannot contain consecutive hyphens.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the space.
  final pulumi.Input<String?>? spaceArn,

  /// Unique ID of the space.
  final pulumi.Input<String?>? spaceId,

  /// Status of the space.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCoreEvaluationRoleArn': ?agentCoreEvaluationRoleArn,
      'dataAccessRoleArn': ?dataAccessRoleArn,
      'domainArn': ?domainArn,
      'domainId': ?domainId,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'spaceArn': ?spaceArn,
      'spaceId': ?spaceId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCoreEvaluationRoleArn: pulumi.decodeOptionalInput(
        map['agentCoreEvaluationRoleArn'],
        pulumi.decodeString,
      ),
      dataAccessRoleArn: pulumi.decodeOptionalInput(
        map['dataAccessRoleArn'],
        pulumi.decodeString,
      ),
      domainArn: pulumi.decodeOptionalInput(
        map['domainArn'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        SpaceEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spaceArn: pulumi.decodeOptionalInput(
        map['spaceArn'],
        pulumi.decodeString,
      ),
      spaceId: pulumi.decodeOptionalInput(map['spaceId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
