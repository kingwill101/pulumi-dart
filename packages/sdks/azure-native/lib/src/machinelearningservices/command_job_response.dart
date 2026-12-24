import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token_response.dart';
import 'command_job_limits_response.dart';
import 'job_resource_configuration_response.dart';
import 'job_service_response.dart';
import 'managed_identity_response.dart';
import 'mpi_response.dart';
import 'notification_setting_response.dart';
import 'py_torch_response.dart';
import 'queue_settings_response.dart';
import 'tensor_flow_response.dart';
import 'user_identity_response.dart';

/// Command job definition.
class CommandJobResponse {
  /// ARM resource ID of the code asset.
  final pulumi.Input<String?>? codeId;

  /// [Required] The command to execute on startup of the job. eg. "python train.py"
  final pulumi.Input<String> command;

  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// Distribution configuration of the job. If set, this should be one of Mpi, Tensorflow, PyTorch, or null.
  final pulumi.Input<dynamic>? distribution;

  /// [Required] The ARM resource ID of the Environment specification for the job.
  final pulumi.Input<String> environmentId;

  /// Environment variables included in the job.
  final pulumi.Input<Map<String, String>?>? environmentVariables;

  /// The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  final pulumi.Input<String?>? experimentName;

  /// Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// Defaults to AmlToken if null.
  final pulumi.Input<dynamic>? identity;

  /// Mapping of input data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? inputs;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Enum to determine the type of job.
  /// Expected value is 'Command'.
  final pulumi.Input<String> jobType;

  /// Command Job limit.
  final pulumi.Input<CommandJobLimitsResponse?>? limits;

  /// Notification setting for the job
  final pulumi.Input<NotificationSettingResponse?>? notificationSetting;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// Input parameters.
  final pulumi.Input<dynamic> parameters;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Queue settings for the job
  final pulumi.Input<QueueSettingsResponse?>? queueSettings;

  /// Compute Resource configuration for the job.
  final pulumi.Input<JobResourceConfigurationResponse?>? resources;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobServiceResponse>?>? services;

  /// Status of the job.
  final pulumi.Input<String> status;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [CommandJobResponse].
  /// [codeId] ARM resource ID of the code asset.
  /// [command] [Required] The command to execute on startup of the job. eg. "python train.py"
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [distribution] Distribution configuration of the job. If set, this should be one of Mpi, Tensorflow, PyTorch, or null.
  /// [environmentId] [Required] The ARM resource ID of the Environment specification for the job.
  /// [environmentVariables] Environment variables included in the job.
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [inputs] Mapping of input data bindings used in the job.
  /// [isArchived] Is the asset archived?
  /// [jobType] Enum to determine the type of job.
  /// [limits] Command Job limit.
  /// [notificationSetting] Notification setting for the job
  /// [outputs] Mapping of output data bindings used in the job.
  /// [parameters] Input parameters.
  /// [properties] The asset property dictionary.
  /// [queueSettings] Queue settings for the job
  /// [resources] Compute Resource configuration for the job.
  /// [services] List of JobEndpoints.
  /// [status] Status of the job.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.codeId,
    required this.command,
    this.componentId,
    this.computeId,
    this.description,
    this.displayName,
    this.distribution,
    required this.environmentId,
    this.environmentVariables,
    pulumi.Input<String?>? experimentName,
    this.identity,
    this.inputs,
    pulumi.Input<bool?>? isArchived,
    required this.jobType,
    this.limits,
    this.notificationSetting,
    this.outputs,
    required this.parameters,
    this.properties,
    this.queueSettings,
    this.resources,
    this.services,
    required this.status,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [distribution].
  pulumi.Output<CommandJobResponseDistributionUnion?>? get distributionValue =>
      switch (distribution) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<CommandJobResponseDistributionUnion?>(
            input,
            (value) => value == null
                ? null
                : CommandJobResponseDistributionUnion.fromValue(value),
          ),
      };

  /// Typed view of [identity].
  pulumi.Output<CommandJobResponseIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<CommandJobResponseIdentityUnion?>(
            input,
            (value) => value == null
                ? null
                : CommandJobResponseIdentityUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeId': ?codeId,
      'command': command,
      'componentId': ?componentId,
      'computeId': ?computeId,
      'description': ?description,
      'displayName': ?displayName,
      'distribution': ?distribution,
      'environmentId': environmentId,
      'environmentVariables': ?environmentVariables,
      'experimentName': ?experimentName,
      'identity': ?identity,
      'inputs': ?inputs,
      'isArchived': ?isArchived,
      'jobType': jobType,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            CommandJobLimitsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'parameters': parameters,
      'properties': ?properties,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettingsResponse,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceConfigurationResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, JobServiceResponse>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  JobServiceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeId: pulumi.decodeOptionalInput(map['codeId'], pulumi.decodeString),
      command: pulumi.decodeInput(map['command'], pulumi.decodeString),
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      computeId: pulumi.decodeOptionalInput(
        map['computeId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        (value) => value,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      experimentName: pulumi.decodeOptionalInput(
        map['experimentName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(map['identity'], (value) => value),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        CommandJobLimitsResponse.fromMap,
      ),
      notificationSetting: pulumi.decodeOptionalObjectInput(
        map['notificationSetting'],
        NotificationSettingResponse.fromMap,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      parameters: pulumi.decodeInput(map['parameters'], (value) => value),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queueSettings: pulumi.decodeOptionalObjectInput(
        map['queueSettings'],
        QueueSettingsResponse.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        JobResourceConfigurationResponse.fromMap,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(value, JobServiceResponse.fromMap),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'distributionType' wire property.
sealed class CommandJobResponseDistributionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobResponseDistributionUnion item => item,
    MpiResponse item => CommandJobResponseDistributionUnionAsMpiResponse(item),
    PyTorchResponse item =>
      CommandJobResponseDistributionUnionAsPyTorchResponse(item),
    TensorFlowResponse item =>
      CommandJobResponseDistributionUnionAsTensorFlowResponse(item),
    Map map => pulumi.decodeObject(
      map,
      CommandJobResponseDistributionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CommandJobResponseDistributionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['distributionType']) {
        'Mpi' => CommandJobResponseDistributionUnionAsMpiResponse(
          MpiResponse.fromMap(map),
        ),
        'PyTorch' => CommandJobResponseDistributionUnionAsPyTorchResponse(
          PyTorchResponse.fromMap(map),
        ),
        'TensorFlow' => CommandJobResponseDistributionUnionAsTensorFlowResponse(
          TensorFlowResponse.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown CommandJobResponseDistributionUnion discriminator',
        ),
      };
}

final class const CommandJobResponseDistributionUnionAsMpiResponse(
  final MpiResponse value,
) extends CommandJobResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {'distributionType': 'Mpi', ...value.toMap()};
}

final class const CommandJobResponseDistributionUnionAsPyTorchResponse(
  final PyTorchResponse value,
) extends CommandJobResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'PyTorch',
    ...value.toMap(),
  };
}

final class const CommandJobResponseDistributionUnionAsTensorFlowResponse(
  final TensorFlowResponse value,
) extends CommandJobResponseDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'TensorFlow',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class CommandJobResponseIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobResponseIdentityUnion item => item,
    AmlTokenResponse item => CommandJobResponseIdentityUnionAsAmlTokenResponse(
      item,
    ),
    ManagedIdentityResponse item =>
      CommandJobResponseIdentityUnionAsManagedIdentityResponse(item),
    UserIdentityResponse item =>
      CommandJobResponseIdentityUnionAsUserIdentityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      CommandJobResponseIdentityUnion.fromMap,
    ),
    _ => throw FormatException('Invalid CommandJobResponseIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => CommandJobResponseIdentityUnionAsAmlTokenResponse(
      AmlTokenResponse.fromMap(map),
    ),
    'Managed' => CommandJobResponseIdentityUnionAsManagedIdentityResponse(
      ManagedIdentityResponse.fromMap(map),
    ),
    'UserIdentity' => CommandJobResponseIdentityUnionAsUserIdentityResponse(
      UserIdentityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown CommandJobResponseIdentityUnion discriminator',
    ),
  };
}

final class const CommandJobResponseIdentityUnionAsAmlTokenResponse(
  final AmlTokenResponse value,
) extends CommandJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const CommandJobResponseIdentityUnionAsManagedIdentityResponse(
  final ManagedIdentityResponse value,
) extends CommandJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const CommandJobResponseIdentityUnionAsUserIdentityResponse(
  final UserIdentityResponse value,
) extends CommandJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}
