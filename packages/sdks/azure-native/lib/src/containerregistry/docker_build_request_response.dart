// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_properties_response.dart';
import 'argument_response.dart';
import 'credentials_response.dart';
import 'platform_properties_response.dart';

/// The parameters for a docker quick build.
class DockerBuildRequestResponse {
  /// The machine configuration of the run agent.
  final pulumi.Input<AgentPropertiesResponse?>? agentConfiguration;

  /// The dedicated agent pool for the run.
  final pulumi.Input<String?>? agentPoolName;

  /// The collection of override arguments to be used when executing the run.
  final pulumi.Input<List<ArgumentResponse>?>? arguments;

  /// The properties that describes a set of credentials that will be used when this run is invoked.
  final pulumi.Input<CredentialsResponse?>? credentials;

  /// The Docker file path relative to the source location.
  final pulumi.Input<String> dockerFilePath;

  /// The fully qualified image names including the repository and tag.
  final pulumi.Input<List<String>?>? imageNames;

  /// The value that indicates whether archiving is enabled for the run or not.
  final pulumi.Input<bool?>? isArchiveEnabled;

  /// The value of this property indicates whether the image built should be pushed to the registry or not.
  final pulumi.Input<bool?>? isPushEnabled;

  /// The template that describes the repository and tag information for run log artifact.
  final pulumi.Input<String?>? logTemplate;

  /// The value of this property indicates whether the image cache is enabled or not.
  final pulumi.Input<bool?>? noCache;

  /// The platform properties against which the run has to happen.
  final pulumi.Input<PlatformPropertiesResponse> platform;

  /// The URL(absolute or relative) of the source context. It can be an URL to a tar or git repository.
  /// If it is relative URL, the relative path should be obtained from calling listBuildSourceUploadUrl API.
  final pulumi.Input<String?>? sourceLocation;

  /// The name of the target build stage for the docker build.
  final pulumi.Input<String?>? target;

  /// Run timeout in seconds.
  final pulumi.Input<int?>? timeout;

  /// The type of the run request.
  /// Expected value is 'DockerBuildRequest'.
  final pulumi.Input<String> type;

  /// Creates a new [DockerBuildRequestResponse].
  /// [agentConfiguration] The machine configuration of the run agent.
  /// [agentPoolName] The dedicated agent pool for the run.
  /// [arguments] The collection of override arguments to be used when executing the run.
  /// [credentials] The properties that describes a set of credentials that will be used when this run is invoked.
  /// [dockerFilePath] The Docker file path relative to the source location.
  /// [imageNames] The fully qualified image names including the repository and tag.
  /// [isArchiveEnabled] The value that indicates whether archiving is enabled for the run or not.
  /// [isPushEnabled] The value of this property indicates whether the image built should be pushed to the registry or not.
  /// [logTemplate] The template that describes the repository and tag information for run log artifact.
  /// [noCache] The value of this property indicates whether the image cache is enabled or not.
  /// [platform] The platform properties against which the run has to happen.
  /// [sourceLocation] The URL(absolute or relative) of the source context. It can be an URL to a tar or git repository.
  /// [target] The name of the target build stage for the docker build.
  /// [timeout] Run timeout in seconds.
  /// [type] The type of the run request.
  new({
    this.agentConfiguration,
    this.agentPoolName,
    this.arguments,
    this.credentials,
    required this.dockerFilePath,
    this.imageNames,
    pulumi.Input<bool?>? isArchiveEnabled,
    pulumi.Input<bool?>? isPushEnabled,
    this.logTemplate,
    pulumi.Input<bool?>? noCache,
    required this.platform,
    this.sourceLocation,
    this.target,
    pulumi.Input<int?>? timeout,
    required this.type,
  }) : isArchiveEnabled = isArchiveEnabled ?? pulumi.Input.fromValue(false),
       isPushEnabled = isPushEnabled ?? pulumi.Input.fromValue(true),
       noCache = noCache ?? pulumi.Input.fromValue(false),
       timeout = timeout ?? pulumi.Input.fromValue(3600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPropertiesResponse,
            Map<String, dynamic>
          >(agentConfiguration, (value) => value.toMap()),
      'agentPoolName': ?agentPoolName,
      'arguments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ArgumentResponse>,
            List<Map<String, dynamic>>
          >(
            arguments,
            (value) =>
                pulumi.Input.encodeList<ArgumentResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialsResponse,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'dockerFilePath': dockerFilePath,
      'imageNames': ?imageNames,
      'isArchiveEnabled': ?isArchiveEnabled,
      'isPushEnabled': ?isPushEnabled,
      'logTemplate': ?logTemplate,
      'noCache': ?noCache,
      'platform':
          pulumi.Input.mapInputValue<
            PlatformPropertiesResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'sourceLocation': ?sourceLocation,
      'target': ?target,
      'timeout': ?timeout,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentConfiguration: pulumi.decodeOptionalObjectInput(
        map['agentConfiguration'],
        AgentPropertiesResponse.fromMap,
      ),
      agentPoolName: pulumi.decodeOptionalInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeObjectList(value, ArgumentResponse.fromMap),
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        CredentialsResponse.fromMap,
      ),
      dockerFilePath: pulumi.decodeInput(
        map['dockerFilePath'],
        pulumi.decodeString,
      ),
      imageNames: pulumi.decodeOptionalInput(
        map['imageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isArchiveEnabled: pulumi.decodeOptionalInput(
        map['isArchiveEnabled'],
        pulumi.decodeBool,
      ),
      isPushEnabled: pulumi.decodeOptionalInput(
        map['isPushEnabled'],
        pulumi.decodeBool,
      ),
      logTemplate: pulumi.decodeOptionalInput(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      noCache: pulumi.decodeOptionalInput(map['noCache'], pulumi.decodeBool),
      platform: pulumi.decodeObjectInput(
        map['platform'],
        PlatformPropertiesResponse.fromMap,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
