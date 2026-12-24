// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStack.
class const GetStackResult({
  /// List of capabilities
  final List<String>? capabilities,

  /// Description of the stack
  final String? description,

  /// Whether the rollback of the stack is disabled when stack creation fails
  final bool? disableRollback,

  /// ARN of the IAM role used to create the stack.
  final String? iamRoleArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// List of SNS topic ARNs to publish stack related events
  final List<String>? notificationArns,

  /// Map of outputs from the stack.
  final Map<String, String>? outputs,

  /// Map of parameters that specify input parameters for the stack.
  final Map<String, String>? parameters,
  final String? region,

  /// Map of tags associated with this stack.
  final Map<String, String>? tags,

  /// Structure containing the template body.
  final String? templateBody,

  /// Amount of time that can pass before the stack status becomes `CREATE_FAILED`
  final int? timeoutInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'description': ?description,
      'disableRollback': ?disableRollback,
      'iamRoleArn': ?iamRoleArn,
      'id': ?id,
      'name': ?name,
      'notificationArns': ?notificationArns,
      'outputs': ?outputs,
      'parameters': ?parameters,
      'region': ?region,
      'tags': ?tags,
      'templateBody': ?templateBody,
      'timeoutInMinutes': ?timeoutInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptional(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableRollback: pulumi.decodeOptional(
        map['disableRollback'],
        pulumi.decodeBool,
      ),
      iamRoleArn: pulumi.decodeOptional(map['iamRoleArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationArns: pulumi.decodeOptional(
        map['notificationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputs: pulumi.decodeOptional(
        map['outputs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateBody: pulumi.decodeOptional(
        map['templateBody'],
        pulumi.decodeString,
      ),
      timeoutInMinutes: pulumi.decodeOptional(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
