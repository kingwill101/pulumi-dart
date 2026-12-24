// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_set_instance_deployment_targets.dart';
import 'stack_set_instance_operation_preferences.dart';

/// {@template pulumi_cloudformation_stack_set_instance_stack_set_instance_args_doc}
/// The set of arguments for StackSetInstance.
/// {@endtemplate}
/// {@macro pulumi_cloudformation_stack_set_instance_stack_set_instance_args_doc}
class const StackSetInstanceArgs({
  /// Target AWS Account ID to create a Stack based on the StackSet. Defaults to current account.
  final pulumi.Input<String?>? accountId,

  /// Specifies whether you are acting as an account administrator in the organization's management account or as a delegated administrator in a member account. Valid values: `SELF` (default), `DELEGATED_ADMIN`.
  final pulumi.Input<String?>? callAs,

  /// AWS Organizations accounts to which StackSets deploys. StackSets doesn't deploy stack instances to the organization management account, even if the organization management account is in your organization or in an OU in your organization. Drift detection is not possible for this argument. See deploymentTargets below.
  final pulumi.Input<StackSetInstanceDeploymentTargets?>? deploymentTargets,

  /// Preferences for how AWS CloudFormation performs a stack set operation.
  final pulumi.Input<StackSetInstanceOperationPreferences?>?
  operationPreferences,

  /// Key-value map of input parameters to override from the StackSet for this Instance.
  final pulumi.Input<Map<String, String>?>? parameterOverrides,

  /// Target AWS Region to create a Stack based on the StackSet. Defaults to current region. Use `stackSetInstanceRegion` instead.
  final pulumi.Input<String?>? region,

  /// During resource destroy, remove Instance from StackSet while keeping the Stack and its associated resources. Must be enabled in the state _before_ destroy operation to take effect. You cannot reassociate a retained Stack or add an existing, saved Stack to a new StackSet. Defaults to `false`.
  final pulumi.Input<bool?>? retainStack,

  /// Target AWS Region to create a Stack based on the StackSet. Defaults to current region.
  final pulumi.Input<String?>? stackSetInstanceRegion,

  /// Name of the StackSet.
  required final pulumi.Input<String> stackSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'callAs': ?callAs,
      'deploymentTargets':
          ?pulumi.Input.mapOptionalInputValue<
            StackSetInstanceDeploymentTargets,
            Map<String, dynamic>
          >(deploymentTargets, (value) => value.toMap()),
      'operationPreferences':
          ?pulumi.Input.mapOptionalInputValue<
            StackSetInstanceOperationPreferences,
            Map<String, dynamic>
          >(operationPreferences, (value) => value.toMap()),
      'parameterOverrides': ?parameterOverrides,
      'region': ?region,
      'retainStack': ?retainStack,
      'stackSetInstanceRegion': ?stackSetInstanceRegion,
      'stackSetName': stackSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      callAs: pulumi.decodeOptionalInput(map['callAs'], pulumi.decodeString),
      deploymentTargets: pulumi.decodeOptionalObjectInput(
        map['deploymentTargets'],
        StackSetInstanceDeploymentTargets.fromMap,
      ),
      operationPreferences: pulumi.decodeOptionalObjectInput(
        map['operationPreferences'],
        StackSetInstanceOperationPreferences.fromMap,
      ),
      parameterOverrides: pulumi.decodeOptionalInput(
        map['parameterOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retainStack: pulumi.decodeOptionalInput(
        map['retainStack'],
        pulumi.decodeBool,
      ),
      stackSetInstanceRegion: pulumi.decodeOptionalInput(
        map['stackSetInstanceRegion'],
        pulumi.decodeString,
      ),
      stackSetName: pulumi.decodeInput(
        map['stackSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
