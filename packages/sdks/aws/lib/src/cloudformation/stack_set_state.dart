// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_set_auto_deployment.dart';
import 'stack_set_managed_execution.dart';
import 'stack_set_operation_preferences.dart';

/// Input properties used for looking up and filtering StackSet resources.
class const StackSetState({
  /// Amazon Resource Number (ARN) of the IAM Role in the administrator account. This must be defined when using the `SELF_MANAGED` permission model.
  final pulumi.Input<String?>? administrationRoleArn,

  /// ARN of the StackSet.
  final pulumi.Input<String?>? arn,

  /// Configuration block containing the auto-deployment model for your StackSet. This can only be defined when using the `SERVICE_MANAGED` permission model.
  final pulumi.Input<StackSetAutoDeployment?>? autoDeployment,

  /// Specifies whether you are acting as an account administrator in the organization's management account or as a delegated administrator in a member account. Valid values: `SELF` (default), `DELEGATED_ADMIN`.
  final pulumi.Input<String?>? callAs,

  /// A list of capabilities. Valid values: `CAPABILITY_IAM`, `CAPABILITY_NAMED_IAM`, `CAPABILITY_AUTO_EXPAND`.
  final pulumi.Input<List<String>?>? capabilities,

  /// Description of the StackSet.
  final pulumi.Input<String?>? description,

  /// Name of the IAM Role in all target accounts for StackSet operations. Defaults to `AWSCloudFormationStackSetExecutionRole` when using the `SELF_MANAGED` permission model. This should not be defined when using the `SERVICE_MANAGED` permission model.
  final pulumi.Input<String?>? executionRoleName,

  /// Configuration block to allow StackSets to perform non-conflicting operations concurrently and queues conflicting operations.
  final pulumi.Input<StackSetManagedExecution?>? managedExecution,

  /// Name of the StackSet. The name must be unique in the region where you create your StackSet. The name can contain only alphanumeric characters (case-sensitive) and hyphens. It must start with an alphabetic character and cannot be longer than 128 characters.
  final pulumi.Input<String?>? name,

  /// Preferences for how AWS CloudFormation performs a stack set update.
  final pulumi.Input<StackSetOperationPreferences?>? operationPreferences,

  /// Key-value map of input parameters for the StackSet template. All template parameters, including those with a `Default`, must be configured or ignored with `lifecycle` configuration block `ignoreChanges` argument. All `NoEcho` template parameters must be ignored with the `lifecycle` configuration block `ignoreChanges` argument.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Describes how the IAM roles required for your StackSet are created. Valid values: `SELF_MANAGED` (default), `SERVICE_MANAGED`.
  final pulumi.Input<String?>? permissionModel,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier of the StackSet.
  final pulumi.Input<String?>? stackSetId,

  /// Key-value map of tags to associate with this StackSet and the Stacks created from it. AWS CloudFormation also propagates these tags to supported resources that are created in the Stacks. A maximum number of 50 tags can be specified. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// String containing the CloudFormation template body. Maximum size: 51,200 bytes. Conflicts with `templateUrl`.
  final pulumi.Input<String?>? templateBody,

  /// String containing the location of a file containing the CloudFormation template body. The URL must point to a template that is located in an Amazon S3 bucket. Maximum location file size: 460,800 bytes. Conflicts with `templateBody`.
  final pulumi.Input<String?>? templateUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrationRoleArn': ?administrationRoleArn,
      'arn': ?arn,
      'autoDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            StackSetAutoDeployment,
            Map<String, dynamic>
          >(autoDeployment, (value) => value.toMap()),
      'callAs': ?callAs,
      'capabilities': ?capabilities,
      'description': ?description,
      'executionRoleName': ?executionRoleName,
      'managedExecution':
          ?pulumi.Input.mapOptionalInputValue<
            StackSetManagedExecution,
            Map<String, dynamic>
          >(managedExecution, (value) => value.toMap()),
      'name': ?name,
      'operationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            StackSetOperationPreferences,
            Map<String, dynamic>
          >(operationPreferences, (value) => value.toMap()),
      'parameters': ?parameters,
      'permissionModel': ?permissionModel,
      'region': ?region,
      'stackSetId': ?stackSetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'templateBody': ?templateBody,
      'templateUrl': ?templateUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrationRoleArn: pulumi.decodeOptionalInput(
        map['administrationRoleArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoDeployment: pulumi.decodeOptionalObjectInput(
        map['autoDeployment'],
        StackSetAutoDeployment.fromMap,
      ),
      callAs: pulumi.decodeOptionalInput(map['callAs'], pulumi.decodeString),
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executionRoleName: pulumi.decodeOptionalInput(
        map['executionRoleName'],
        pulumi.decodeString,
      ),
      managedExecution: pulumi.decodeOptionalObjectInput(
        map['managedExecution'],
        StackSetManagedExecution.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationPreferences: pulumi.decodeOptionalObjectInput(
        map['operationPreferences'],
        StackSetOperationPreferences.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      permissionModel: pulumi.decodeOptionalInput(
        map['permissionModel'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stackSetId: pulumi.decodeOptionalInput(
        map['stackSetId'],
        pulumi.decodeString,
      ),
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
    );
  }
}
