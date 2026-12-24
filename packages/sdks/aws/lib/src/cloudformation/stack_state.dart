// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Stack resources.
class const StackState({
  /// A list of capabilities.
  /// Valid values: `CAPABILITY_IAM`, `CAPABILITY_NAMED_IAM`, or `CAPABILITY_AUTO_EXPAND`
  final pulumi.Input<List<String>?>? capabilities,

  /// Set to true to disable rollback of the stack if stack creation failed.
  /// Conflicts with `onFailure`.
  final pulumi.Input<bool?>? disableRollback,

  /// The ARN of an IAM role that AWS CloudFormation assumes to create the stack. If you don't specify a value, AWS CloudFormation uses the role that was previously associated with the stack. If no role is available, AWS CloudFormation uses a temporary session that is generated from your user credentials.
  final pulumi.Input<String?>? iamRoleArn,

  /// Stack name.
  final pulumi.Input<String?>? name,

  /// A list of SNS topic ARNs to publish stack related events.
  final pulumi.Input<List<String>?>? notificationArns,

  /// Action to be taken if stack creation fails. This must be
  /// one of: `DO_NOTHING`, `ROLLBACK`, or `DELETE`. Conflicts with `disableRollback`.
  final pulumi.Input<String?>? onFailure,

  /// A map of outputs from the stack.
  final pulumi.Input<Map<String, String>?>? outputs,

  /// A map of Parameter structures that specify input parameters for the stack.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Structure containing the stack policy body.
  /// Conflicts w/ `policyUrl`.
  final pulumi.Input<String?>? policyBody,

  /// Location of a file containing the stack policy.
  /// Conflicts w/ `policyBody`.
  final pulumi.Input<String?>? policyUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with this stack. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Structure containing the template body (max size: 51,200 bytes).
  final pulumi.Input<String?>? templateBody,

  /// Location of a file containing the template body (max size: 460,800 bytes).
  final pulumi.Input<String?>? templateUrl,

  /// The amount of time that can pass before the stack status becomes `CREATE_FAILED`.
  final pulumi.Input<int?>? timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'disableRollback': ?disableRollback,
      'iamRoleArn': ?iamRoleArn,
      'name': ?name,
      'notificationArns': ?notificationArns,
      'onFailure': ?onFailure,
      'outputs': ?outputs,
      'parameters': ?parameters,
      'policyBody': ?policyBody,
      'policyUrl': ?policyUrl,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'templateBody': ?templateBody,
      'templateUrl': ?templateUrl,
      'timeoutInMinutes': ?timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disableRollback: pulumi.decodeOptionalInput(
        map['disableRollback'],
        pulumi.decodeBool,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationArns: pulumi.decodeOptionalInput(
        map['notificationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      onFailure: pulumi.decodeOptionalInput(
        map['onFailure'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      policyBody: pulumi.decodeOptionalInput(
        map['policyBody'],
        pulumi.decodeString,
      ),
      policyUrl: pulumi.decodeOptionalInput(
        map['policyUrl'],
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
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      templateUrl: pulumi.decodeOptionalInput(
        map['templateUrl'],
        pulumi.decodeString,
      ),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
