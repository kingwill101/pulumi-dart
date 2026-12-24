// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_properties_response.dart';
import 'credentials_response.dart';
import 'platform_properties_response.dart';
import 'set_value_response.dart';

/// The parameters for a quick task run request.
class EncodedTaskRunRequestResponse {
  /// The machine configuration of the run agent.
  final pulumi.Input<AgentPropertiesResponse?>? agentConfiguration;

  /// The dedicated agent pool for the run.
  final pulumi.Input<String?>? agentPoolName;

  /// The properties that describes a set of credentials that will be used when this run is invoked.
  final pulumi.Input<CredentialsResponse?>? credentials;

  /// Base64 encoded value of the template/definition file content.
  final pulumi.Input<String> encodedTaskContent;

  /// Base64 encoded value of the parameters/values file content.
  final pulumi.Input<String?>? encodedValuesContent;

  /// The value that indicates whether archiving is enabled for the run or not.
  final pulumi.Input<bool?>? isArchiveEnabled;

  /// The template that describes the repository and tag information for run log artifact.
  final pulumi.Input<String?>? logTemplate;

  /// The platform properties against which the run has to happen.
  final pulumi.Input<PlatformPropertiesResponse> platform;

  /// The URL(absolute or relative) of the source context. It can be an URL to a tar or git repository.
  /// If it is relative URL, the relative path should be obtained from calling listBuildSourceUploadUrl API.
  final pulumi.Input<String?>? sourceLocation;

  /// Run timeout in seconds.
  final pulumi.Input<int?>? timeout;

  /// The type of the run request.
  /// Expected value is 'EncodedTaskRunRequest'.
  final pulumi.Input<String> type;

  /// The collection of overridable values that can be passed when running a task.
  final pulumi.Input<List<SetValueResponse>?>? values;

  /// Creates a new [EncodedTaskRunRequestResponse].
  /// [agentConfiguration] The machine configuration of the run agent.
  /// [agentPoolName] The dedicated agent pool for the run.
  /// [credentials] The properties that describes a set of credentials that will be used when this run is invoked.
  /// [encodedTaskContent] Base64 encoded value of the template/definition file content.
  /// [encodedValuesContent] Base64 encoded value of the parameters/values file content.
  /// [isArchiveEnabled] The value that indicates whether archiving is enabled for the run or not.
  /// [logTemplate] The template that describes the repository and tag information for run log artifact.
  /// [platform] The platform properties against which the run has to happen.
  /// [sourceLocation] The URL(absolute or relative) of the source context. It can be an URL to a tar or git repository.
  /// [timeout] Run timeout in seconds.
  /// [type] The type of the run request.
  /// [values] The collection of overridable values that can be passed when running a task.
  new({
    this.agentConfiguration,
    this.agentPoolName,
    this.credentials,
    required this.encodedTaskContent,
    this.encodedValuesContent,
    pulumi.Input<bool?>? isArchiveEnabled,
    this.logTemplate,
    required this.platform,
    this.sourceLocation,
    pulumi.Input<int?>? timeout,
    required this.type,
    this.values,
  }) : isArchiveEnabled = isArchiveEnabled ?? pulumi.Input.fromValue(false),
       timeout = timeout ?? pulumi.Input.fromValue(3600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPropertiesResponse,
            Map<String, dynamic>
          >(agentConfiguration, (value) => value.toMap()),
      'agentPoolName': ?agentPoolName,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialsResponse,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'encodedTaskContent': encodedTaskContent,
      'encodedValuesContent': ?encodedValuesContent,
      'isArchiveEnabled': ?isArchiveEnabled,
      'logTemplate': ?logTemplate,
      'platform':
          pulumi.Input.mapInputValue<
            PlatformPropertiesResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'sourceLocation': ?sourceLocation,
      'timeout': ?timeout,
      'type': type,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<SetValueResponse>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<SetValueResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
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
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        CredentialsResponse.fromMap,
      ),
      encodedTaskContent: pulumi.decodeInput(
        map['encodedTaskContent'],
        pulumi.decodeString,
      ),
      encodedValuesContent: pulumi.decodeOptionalInput(
        map['encodedValuesContent'],
        pulumi.decodeString,
      ),
      isArchiveEnabled: pulumi.decodeOptionalInput(
        map['isArchiveEnabled'],
        pulumi.decodeBool,
      ),
      logTemplate: pulumi.decodeOptionalInput(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeObjectInput(
        map['platform'],
        PlatformPropertiesResponse.fromMap,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(value, SetValueResponse.fromMap),
      ),
    );
  }
}
