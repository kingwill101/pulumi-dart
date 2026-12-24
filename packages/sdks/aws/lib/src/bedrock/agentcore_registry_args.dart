// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_registry_approval_configuration.dart';
import 'agentcore_registry_authorizer_configuration.dart';
import 'agentcore_registry_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_registry_agentcore_registry_args_doc}
/// The set of arguments for AgentcoreRegistry.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_registry_agentcore_registry_args_doc}
class const AgentcoreRegistryArgs({
  /// Approval configuration for registry records. See below.
  final pulumi.Input<List<AgentcoreRegistryApprovalConfiguration>?>?
  approvalConfigurations,

  /// Authorizer configuration for the registry. Required when `authorizerType` is `CUSTOM_JWT`. See below.
  final pulumi.Input<AgentcoreRegistryAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Type of authorizer to use for the registry. Valid values are `AWS_IAM` (default) and `CUSTOM_JWT`. This controls the authorization method for the Search and Invoke APIs used by consumers.
  final pulumi.Input<String?>? authorizerType,

  /// Description of the registry.
  final pulumi.Input<String?>? description,

  /// Name of the registry. Must be unique within your account, start with a letter or number, and contain only letters, numbers, underscores, hyphens, periods, and forward slashes. Maximum length of 64 characters.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AgentcoreRegistryTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreRegistryApprovalConfiguration>,
            List<Map<String, dynamic>>
          >(
            approvalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreRegistryApprovalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreRegistryAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'authorizerType': ?authorizerType,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreRegistryTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalConfigurations: pulumi.decodeOptionalInput(
        map['approvalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreRegistryApprovalConfiguration.fromMap,
        ),
      ),
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        AgentcoreRegistryAuthorizerConfiguration.fromMap,
      ),
      authorizerType: pulumi.decodeOptionalInput(
        map['authorizerType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreRegistryTimeouts.fromMap,
      ),
    );
  }
}
