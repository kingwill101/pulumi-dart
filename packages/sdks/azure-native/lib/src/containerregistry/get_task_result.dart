import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_properties_response.dart';
import 'credentials_response.dart';
import 'docker_build_step_response.dart';
import 'encoded_task_step_response.dart';
import 'file_task_step_response.dart';
import 'identity_properties_response.dart';
import 'platform_properties_response.dart';
import 'system_data_response.dart';
import 'trigger_properties_response.dart';

/// Result data returned by getTask.
class GetTaskResult {
  /// The machine configuration of the run agent.
  final AgentPropertiesResponse? agentConfiguration;

  /// The dedicated agent pool for the task.
  final String? agentPoolName;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The creation date of task.
  final String? creationDate;

  /// The properties that describes a set of credentials that will be used when this run is invoked.
  final CredentialsResponse? credentials;

  /// The resource ID.
  final String? id;

  /// Identity for the resource.
  final IdentityPropertiesResponse? identity;

  /// The value of this property indicates whether the task resource is system task or not.
  final bool? isSystemTask;

  /// The location of the resource. This cannot be changed after the resource is created.
  final String? location;

  /// The template that describes the repository and tag information for run log artifact.
  final String? logTemplate;

  /// The name of the resource.
  final String? name;

  /// The platform properties against which the run has to happen.
  final PlatformPropertiesResponse? platform;

  /// The provisioning state of the task.
  final String? provisioningState;

  /// The current status of task.
  final String? status;

  /// The properties of a task step.
  final dynamic step;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// The tags of the resource.
  final Map<String, String>? tags;

  /// Run timeout in seconds.
  final int? timeout;

  /// The properties that describe all triggers for the task.
  final TriggerPropertiesResponse? trigger;

  /// The type of the resource.
  final String? type;

  /// Creates a new [GetTaskResult].
  /// [agentConfiguration] The machine configuration of the run agent.
  /// [agentPoolName] The dedicated agent pool for the task.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [creationDate] The creation date of task.
  /// [credentials] The properties that describes a set of credentials that will be used when this run is invoked.
  /// [id] The resource ID.
  /// [identity] Identity for the resource.
  /// [isSystemTask] The value of this property indicates whether the task resource is system task or not.
  /// [location] The location of the resource. This cannot be changed after the resource is created.
  /// [logTemplate] The template that describes the repository and tag information for run log artifact.
  /// [name] The name of the resource.
  /// [platform] The platform properties against which the run has to happen.
  /// [provisioningState] The provisioning state of the task.
  /// [status] The current status of task.
  /// [step] The properties of a task step.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] The tags of the resource.
  /// [timeout] Run timeout in seconds.
  /// [trigger] The properties that describe all triggers for the task.
  /// [type] The type of the resource.
  new({
    this.agentConfiguration,
    this.agentPoolName,
    this.azureApiVersion,
    this.creationDate,
    this.credentials,
    this.id,
    this.identity,
    bool? isSystemTask,
    this.location,
    this.logTemplate,
    this.name,
    this.platform,
    this.provisioningState,
    this.status,
    this.step,
    this.systemData,
    this.tags,
    int? timeout,
    this.trigger,
    this.type,
  }) : isSystemTask = isSystemTask ?? false,
       timeout = timeout ?? 3600;

  /// Typed view of [step].
  GetTaskResultStepUnion? get stepValue =>
      pulumi.decodeOptional(step, GetTaskResultStepUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentConfiguration': ?agentConfiguration?.toMap(),
      'agentPoolName': ?agentPoolName,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'credentials': ?credentials?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isSystemTask': ?isSystemTask,
      'location': ?location,
      'logTemplate': ?logTemplate,
      'name': ?name,
      'platform': ?platform?.toMap(),
      'provisioningState': ?provisioningState,
      'status': ?status,
      'step': ?step,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeout': ?timeout,
      'trigger': ?trigger?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentConfiguration: pulumi.decodeNullableObject(
        map['agentConfiguration'],
        AgentPropertiesResponse.fromMap,
      ),
      agentPoolName: pulumi.decodeOptional(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        CredentialsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      isSystemTask: pulumi.decodeOptional(
        map['isSystemTask'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logTemplate: pulumi.decodeOptional(
        map['logTemplate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platform: pulumi.decodeNullableObject(
        map['platform'],
        PlatformPropertiesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      step: pulumi.decodeOptional(map['step'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      trigger: pulumi.decodeNullableObject(
        map['trigger'],
        TriggerPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetTaskResultStepUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetTaskResultStepUnion item => item,
    DockerBuildStepResponse item =>
      GetTaskResultStepUnionAsDockerBuildStepResponse(item),
    EncodedTaskStepResponse item =>
      GetTaskResultStepUnionAsEncodedTaskStepResponse(item),
    FileTaskStepResponse item => GetTaskResultStepUnionAsFileTaskStepResponse(
      item,
    ),
    Map map => pulumi.decodeObject(map, GetTaskResultStepUnion.fromMap),
    _ => throw FormatException('Invalid GetTaskResultStepUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Docker' => GetTaskResultStepUnionAsDockerBuildStepResponse(
      DockerBuildStepResponse.fromMap(map),
    ),
    'EncodedTask' => GetTaskResultStepUnionAsEncodedTaskStepResponse(
      EncodedTaskStepResponse.fromMap(map),
    ),
    'FileTask' => GetTaskResultStepUnionAsFileTaskStepResponse(
      FileTaskStepResponse.fromMap(map),
    ),
    _ => throw FormatException('Unknown GetTaskResultStepUnion discriminator'),
  };
}

final class const GetTaskResultStepUnionAsDockerBuildStepResponse(
  final DockerBuildStepResponse value,
) extends GetTaskResultStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Docker', ...value.toMap()};
}

final class const GetTaskResultStepUnionAsEncodedTaskStepResponse(
  final EncodedTaskStepResponse value,
) extends GetTaskResultStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'EncodedTask', ...value.toMap()};
}

final class const GetTaskResultStepUnionAsFileTaskStepResponse(
  final FileTaskStepResponse value,
) extends GetTaskResultStepUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FileTask', ...value.toMap()};
}
