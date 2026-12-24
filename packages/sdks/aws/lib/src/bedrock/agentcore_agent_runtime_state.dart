// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_agent_runtime_artifact.dart';
import 'agentcore_agent_runtime_authorizer_configuration.dart';
import 'agentcore_agent_runtime_filesystem_configuration.dart';
import 'agentcore_agent_runtime_lifecycle_configuration.dart';
import 'agentcore_agent_runtime_network_configuration.dart';
import 'agentcore_agent_runtime_protocol_configuration.dart';
import 'agentcore_agent_runtime_request_header_configuration.dart';
import 'agentcore_agent_runtime_timeouts.dart';
import 'agentcore_agent_runtime_workload_identity_detail.dart';

/// Input properties used for looking up and filtering AgentcoreAgentRuntime resources.
class const AgentcoreAgentRuntimeState({
  /// ARN of the Agent Runtime.
  final pulumi.Input<String?>? agentRuntimeArn,

  /// Artifact configuration for the agent runtime, either a container image or code stored in Amazon S3. See `agentRuntimeArtifact` below.
  final pulumi.Input<AgentcoreAgentRuntimeAgentRuntimeArtifact?>?
  agentRuntimeArtifact,

  /// Unique identifier of the Agent Runtime.
  final pulumi.Input<String?>? agentRuntimeId,

  /// Name of the agent runtime.
  final pulumi.Input<String?>? agentRuntimeName,

  /// Version of the Agent Runtime.
  final pulumi.Input<String?>? agentRuntimeVersion,

  /// Authorization configuration for authenticating incoming requests. See `authorizerConfiguration` below.
  final pulumi.Input<AgentcoreAgentRuntimeAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Description of the agent runtime.
  final pulumi.Input<String?>? description,

  /// Map of environment variables to pass to the container.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// List of filesystems to mount into the agent runtime. Up to 5 entries are supported. Each entry is one of session storage, Amazon S3 Files access point, or Amazon EFS access point. See `filesystemConfiguration` below.
  final pulumi.Input<List<AgentcoreAgentRuntimeFilesystemConfiguration>?>?
  filesystemConfigurations,

  /// Runtime session and resource lifecycle configuration for the agent runtime. See `lifecycleConfiguration` below.
  final pulumi.Input<List<AgentcoreAgentRuntimeLifecycleConfiguration>?>?
  lifecycleConfigurations,

  /// Network configuration for the agent runtime. See `networkConfiguration` below.
  final pulumi.Input<AgentcoreAgentRuntimeNetworkConfiguration?>?
  networkConfiguration,

  /// Platform version that controls how the agent runtime starts your agent. Valid values: `V1`, `V2`. When omitted, a new agent runtime uses `V1` and an existing agent runtime keeps its current platform version. `V2` restores each instance from a prepared snapshot, which keeps cold starts consistent regardless of image size. On `V2`, creates and updates take minutes rather than seconds, `environmentVariables` has a smaller total size limit, and availability is limited to a subset of Regions. See [Platform versions](https://docs.aws.amazon.com/bedrock-agentcore/latest/devguide/runtime-how-it-works.html#runtime-platform-versions) for details.
  final pulumi.Input<String?>? platformVersion,

  /// Protocol configuration for the agent runtime. See `protocolConfiguration` below.
  final pulumi.Input<AgentcoreAgentRuntimeProtocolConfiguration?>?
  protocolConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for HTTP request headers that will be passed through to the runtime. See `requestHeaderConfiguration` below.
  final pulumi.Input<AgentcoreAgentRuntimeRequestHeaderConfiguration?>?
  requestHeaderConfiguration,

  /// ARN of the IAM role that the agent runtime assumes to access AWS services.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcoreAgentRuntimeTimeouts?>? timeouts,

  /// Workload identity details for the agent runtime. See `workloadIdentityDetails` below.
  final pulumi.Input<List<AgentcoreAgentRuntimeWorkloadIdentityDetail>?>?
  workloadIdentityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentRuntimeArn': ?agentRuntimeArn,
      'agentRuntimeArtifact':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAgentRuntimeArtifact,
            Map<String, dynamic>
          >(agentRuntimeArtifact, (value) => value.toMap()),
      'agentRuntimeId': ?agentRuntimeId,
      'agentRuntimeName': ?agentRuntimeName,
      'agentRuntimeVersion': ?agentRuntimeVersion,
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'description': ?description,
      'environmentVariables': ?environmentVariables,
      'filesystemConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreAgentRuntimeFilesystemConfiguration>,
            List<Map<String, dynamic>>
          >(
            filesystemConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreAgentRuntimeFilesystemConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreAgentRuntimeLifecycleConfiguration>,
            List<Map<String, dynamic>>
          >(
            lifecycleConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreAgentRuntimeLifecycleConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'platformVersion': ?platformVersion,
      'protocolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeProtocolConfiguration,
            Map<String, dynamic>
          >(protocolConfiguration, (value) => value.toMap()),
      'region': ?region,
      'requestHeaderConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeRequestHeaderConfiguration,
            Map<String, dynamic>
          >(requestHeaderConfiguration, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workloadIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreAgentRuntimeWorkloadIdentityDetail>,
            List<Map<String, dynamic>>
          >(
            workloadIdentityDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreAgentRuntimeWorkloadIdentityDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentRuntimeArn: pulumi.decodeOptionalInput(
        map['agentRuntimeArn'],
        pulumi.decodeString,
      ),
      agentRuntimeArtifact: pulumi.decodeOptionalObjectInput(
        map['agentRuntimeArtifact'],
        AgentcoreAgentRuntimeAgentRuntimeArtifact.fromMap,
      ),
      agentRuntimeId: pulumi.decodeOptionalInput(
        map['agentRuntimeId'],
        pulumi.decodeString,
      ),
      agentRuntimeName: pulumi.decodeOptionalInput(
        map['agentRuntimeName'],
        pulumi.decodeString,
      ),
      agentRuntimeVersion: pulumi.decodeOptionalInput(
        map['agentRuntimeVersion'],
        pulumi.decodeString,
      ),
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        AgentcoreAgentRuntimeAuthorizerConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      filesystemConfigurations: pulumi.decodeOptionalInput(
        map['filesystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreAgentRuntimeFilesystemConfiguration.fromMap,
        ),
      ),
      lifecycleConfigurations: pulumi.decodeOptionalInput(
        map['lifecycleConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreAgentRuntimeLifecycleConfiguration.fromMap,
        ),
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        AgentcoreAgentRuntimeNetworkConfiguration.fromMap,
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      protocolConfiguration: pulumi.decodeOptionalObjectInput(
        map['protocolConfiguration'],
        AgentcoreAgentRuntimeProtocolConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestHeaderConfiguration: pulumi.decodeOptionalObjectInput(
        map['requestHeaderConfiguration'],
        AgentcoreAgentRuntimeRequestHeaderConfiguration.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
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
        AgentcoreAgentRuntimeTimeouts.fromMap,
      ),
      workloadIdentityDetails: pulumi.decodeOptionalInput(
        map['workloadIdentityDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreAgentRuntimeWorkloadIdentityDetail.fromMap,
        ),
      ),
    );
  }
}
