// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_model_response.dart';
import 'auto_deployment_response.dart';
import 'operation_preferences_response.dart';
import 'parameter_response.dart';
import 'stack_instances_response.dart';
import 'tag_response.dart';

/// Definition of awsCloudFormationStackSet
class const AwsCloudFormationStackSetPropertiesResponse({
  /// The Amazon Resource Number (ARN) of the IAM role to use to create this stack set. Specify an IAM role only if you are using customized administrator roles to control which users or groups can manage specific stack sets within the same administrator account.
  final pulumi.Input<String?>? administrationRoleARN,

  /// Describes whether StackSets automatically deploys to AWS Organizations accounts that are added to the target organization or organizational unit (OU). Specify only if PermissionModel is SERVICE_MANAGED.
  final pulumi.Input<AutoDeploymentResponse?>? autoDeployment,

  /// Specifies the AWS account that you are acting from. By default, SELF is specified. For self-managed permissions, specify SELF; for service-managed permissions, if you are signed in to the organization's management account, specify SELF. If you are signed in to a delegated administrator account, specify DELEGATED_ADMIN.
  final pulumi.Input<String?>? callAs,

  /// In some cases, you must explicitly acknowledge that your stack set template contains certain capabilities in order for AWS CloudFormation to create the stack set and related stack instances.
  final pulumi.Input<List<String>?>? capabilities,

  /// A description of the stack set. You can use the description to identify the stack set's purpose or other important information.
  final pulumi.Input<String?>? description,

  /// The name of the IAM execution role to use to create the stack set. If you do not specify an execution role, AWS CloudFormation uses the AWSCloudFormationStackSetExecutionRole role for the stack set operation.
  final pulumi.Input<String?>? executionRoleName,

  /// Describes whether StackSets performs non-conflicting operations concurrently and queues conflicting operations.
  final pulumi.Input<ActiveModelResponse?>? managedExecution,

  /// The user-specified preferences for how AWS CloudFormation performs a stack set operation.
  final pulumi.Input<OperationPreferencesResponse?>? operationPreferences,

  /// The input parameters for the stack set template.
  final pulumi.Input<List<ParameterResponse>?>? parameters,

  /// Describes how the IAM roles required for stack set operations are created. By default, SELF-MANAGED is specified.
  final pulumi.Input<String?>? permissionModel,

  /// A group of stack instances with parameters in some specific accounts and regions.
  final pulumi.Input<List<StackInstancesResponse>?>? stackInstancesGroup,

  /// The ID of the stack set that you're creating.
  final pulumi.Input<String?>? stackSetId,

  /// The name to associate with the stack set. The name must be unique in the Region where you create your stack set.
  final pulumi.Input<String?>? stackSetName,

  /// The key-value pairs to associate with this stack set and the stacks created from it. AWS CloudFormation also propagates these tags to supported resources that are created in the stacks. A maximum number of 50 tags can be specified.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The structure that contains the template body, with a minimum length of 1 byte and a maximum length of 51,200 bytes.
  final pulumi.Input<String?>? templateBody,

  /// Location of file containing the template body. The URL must point to a template (max size: 460,800 bytes) that is located in an Amazon S3 bucket.
  final pulumi.Input<String?>? templateURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrationRoleARN': ?administrationRoleARN,
      'autoDeployment':
          ?pulumi.Input.mapOptionalInputValue<
            AutoDeploymentResponse,
            Map<String, dynamic>
          >(autoDeployment, (value) => value.toMap()),
      'callAs': ?callAs,
      'capabilities': ?capabilities,
      'description': ?description,
      'executionRoleName': ?executionRoleName,
      'managedExecution':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveModelResponse,
            Map<String, dynamic>
          >(managedExecution, (value) => value.toMap()),
      'operationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            OperationPreferencesResponse,
            Map<String, dynamic>
          >(operationPreferences, (value) => value.toMap()),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissionModel': ?permissionModel,
      'stackInstancesGroup':
          ?pulumi.Input.mapOptionalInputValue<
            List<StackInstancesResponse>,
            List<Map<String, dynamic>>
          >(
            stackInstancesGroup,
            (value) =>
                pulumi.Input.encodeList<
                  StackInstancesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stackSetId': ?stackSetId,
      'stackSetName': ?stackSetName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'templateBody': ?templateBody,
      'templateURL': ?templateURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrationRoleARN: pulumi.decodeOptionalInput(
        map['administrationRoleARN'],
        pulumi.decodeString,
      ),
      autoDeployment: pulumi.decodeOptionalObjectInput(
        map['autoDeployment'],
        AutoDeploymentResponse.fromMap,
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
        ActiveModelResponse.fromMap,
      ),
      operationPreferences: pulumi.decodeOptionalObjectInput(
        map['operationPreferences'],
        OperationPreferencesResponse.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, ParameterResponse.fromMap),
      ),
      permissionModel: pulumi.decodeOptionalInput(
        map['permissionModel'],
        pulumi.decodeString,
      ),
      stackInstancesGroup: pulumi.decodeOptionalInput(
        map['stackInstancesGroup'],
        (value) =>
            pulumi.decodeObjectList(value, StackInstancesResponse.fromMap),
      ),
      stackSetId: pulumi.decodeOptionalInput(
        map['stackSetId'],
        pulumi.decodeString,
      ),
      stackSetName: pulumi.decodeOptionalInput(
        map['stackSetName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      templateURL: pulumi.decodeOptionalInput(
        map['templateURL'],
        pulumi.decodeString,
      ),
    );
  }
}
