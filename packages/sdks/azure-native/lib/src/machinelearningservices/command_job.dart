import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'command_job_limits.dart';
import 'custom_model_job_input.dart';
import 'custom_model_job_output.dart';
import 'job_resource_configuration.dart';
import 'job_service.dart';
import 'literal_job_input.dart';
import 'managed_identity.dart';
import 'mlflow_model_job_input.dart';
import 'mlflow_model_job_output.dart';
import 'mltable_job_input.dart';
import 'mltable_job_output.dart';
import 'mpi.dart';
import 'notification_setting.dart';
import 'py_torch.dart';
import 'queue_settings.dart';
import 'tensor_flow.dart';
import 'triton_model_job_input.dart';
import 'triton_model_job_output.dart';
import 'uri_file_job_input.dart';
import 'uri_file_job_output.dart';
import 'uri_folder_job_input.dart';
import 'uri_folder_job_output.dart';
import 'user_identity.dart';

/// Command job definition.
class CommandJob {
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
  final pulumi.Input<CommandJobLimits?>? limits;

  /// Notification setting for the job
  final pulumi.Input<NotificationSetting?>? notificationSetting;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Queue settings for the job
  final pulumi.Input<QueueSettings?>? queueSettings;

  /// Compute Resource configuration for the job.
  final pulumi.Input<JobResourceConfiguration?>? resources;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobService>?>? services;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [CommandJob].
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
  /// [properties] The asset property dictionary.
  /// [queueSettings] Queue settings for the job
  /// [resources] Compute Resource configuration for the job.
  /// [services] List of JobEndpoints.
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
    this.properties,
    this.queueSettings,
    this.resources,
    this.services,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [distribution].
  pulumi.Output<CommandJobDistributionUnion?>? get distributionValue =>
      switch (distribution) {
        null => null,
        final input => pulumi.decodeUnionInput<CommandJobDistributionUnion?>(
          input,
          (value) => value == null
              ? null
              : CommandJobDistributionUnion.fromValue(value),
        ),
      };

  /// Typed view of [identity].
  pulumi.Output<CommandJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<CommandJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : CommandJobIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, CommandJobInputsUnion>?>? get inputsValue =>
      inputs?.toOutput().apply<Map<String, CommandJobInputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, CommandJobInputsUnion>>(
          value,
          (items) => pulumi.decodeMap<CommandJobInputsUnion>(
            items,
            CommandJobInputsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, CommandJobOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, CommandJobOutputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, CommandJobOutputsUnion>>(
          value,
          (items) => pulumi.decodeMap<CommandJobOutputsUnion>(
            items,
            CommandJobOutputsUnion.fromValue,
          ),
        ),
      );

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
            CommandJobLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSetting,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'properties': ?properties,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettings,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            JobResourceConfiguration,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, JobService>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<JobService, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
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
        CommandJobLimits.fromMap,
      ),
      notificationSetting: pulumi.decodeOptionalObjectInput(
        map['notificationSetting'],
        NotificationSetting.fromMap,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queueSettings: pulumi.decodeOptionalObjectInput(
        map['queueSettings'],
        QueueSettings.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        JobResourceConfiguration.fromMap,
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(value, JobService.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'distributionType' wire property.
sealed class CommandJobDistributionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobDistributionUnion item => item,
    Mpi item => CommandJobDistributionUnionAsMpi(item),
    PyTorch item => CommandJobDistributionUnionAsPyTorch(item),
    TensorFlow item => CommandJobDistributionUnionAsTensorFlow(item),
    Map map => pulumi.decodeObject(map, CommandJobDistributionUnion.fromMap),
    _ => throw FormatException('Invalid CommandJobDistributionUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['distributionType']) {
        'Mpi' => CommandJobDistributionUnionAsMpi(Mpi.fromMap(map)),
        'PyTorch' => CommandJobDistributionUnionAsPyTorch(PyTorch.fromMap(map)),
        'TensorFlow' => CommandJobDistributionUnionAsTensorFlow(
          TensorFlow.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown CommandJobDistributionUnion discriminator',
        ),
      };
}

final class const CommandJobDistributionUnionAsMpi(final Mpi value)
    extends CommandJobDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {'distributionType': 'Mpi', ...value.toMap()};
}

final class const CommandJobDistributionUnionAsPyTorch(final PyTorch value)
    extends CommandJobDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'PyTorch',
    ...value.toMap(),
  };
}

final class const CommandJobDistributionUnionAsTensorFlow(
  final TensorFlow value,
) extends CommandJobDistributionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'distributionType': 'TensorFlow',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class CommandJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobIdentityUnion item => item,
    AmlToken item => CommandJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => CommandJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => CommandJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, CommandJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid CommandJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => CommandJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => CommandJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => CommandJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException('Unknown CommandJobIdentityUnion discriminator'),
  };
}

final class const CommandJobIdentityUnionAsAmlToken(final AmlToken value)
    extends CommandJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const CommandJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends CommandJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const CommandJobIdentityUnionAsUserIdentity(
  final UserIdentity value,
) extends CommandJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class CommandJobInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobInputsUnion item => item,
    CustomModelJobInput item => CommandJobInputsUnionAsCustomModelJobInput(
      item,
    ),
    LiteralJobInput item => CommandJobInputsUnionAsLiteralJobInput(item),
    MLFlowModelJobInput item => CommandJobInputsUnionAsMLFlowModelJobInput(
      item,
    ),
    MLTableJobInput item => CommandJobInputsUnionAsMLTableJobInput(item),
    TritonModelJobInput item => CommandJobInputsUnionAsTritonModelJobInput(
      item,
    ),
    UriFileJobInput item => CommandJobInputsUnionAsUriFileJobInput(item),
    UriFolderJobInput item => CommandJobInputsUnionAsUriFolderJobInput(item),
    Map map => pulumi.decodeObject(map, CommandJobInputsUnion.fromMap),
    _ => throw FormatException('Invalid CommandJobInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => CommandJobInputsUnionAsCustomModelJobInput(
      CustomModelJobInput.fromMap(map),
    ),
    'literal' => CommandJobInputsUnionAsLiteralJobInput(
      LiteralJobInput.fromMap(map),
    ),
    'mlflow_model' => CommandJobInputsUnionAsMLFlowModelJobInput(
      MLFlowModelJobInput.fromMap(map),
    ),
    'mltable' => CommandJobInputsUnionAsMLTableJobInput(
      MLTableJobInput.fromMap(map),
    ),
    'triton_model' => CommandJobInputsUnionAsTritonModelJobInput(
      TritonModelJobInput.fromMap(map),
    ),
    'uri_file' => CommandJobInputsUnionAsUriFileJobInput(
      UriFileJobInput.fromMap(map),
    ),
    'uri_folder' => CommandJobInputsUnionAsUriFolderJobInput(
      UriFolderJobInput.fromMap(map),
    ),
    _ => throw FormatException('Unknown CommandJobInputsUnion discriminator'),
  };
}

final class const CommandJobInputsUnionAsCustomModelJobInput(
  final CustomModelJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const CommandJobInputsUnionAsLiteralJobInput(
  final LiteralJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const CommandJobInputsUnionAsMLFlowModelJobInput(
  final MLFlowModelJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const CommandJobInputsUnionAsMLTableJobInput(
  final MLTableJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const CommandJobInputsUnionAsTritonModelJobInput(
  final TritonModelJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const CommandJobInputsUnionAsUriFileJobInput(
  final UriFileJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const CommandJobInputsUnionAsUriFolderJobInput(
  final UriFolderJobInput value,
) extends CommandJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class CommandJobOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CommandJobOutputsUnion item => item,
    CustomModelJobOutput item => CommandJobOutputsUnionAsCustomModelJobOutput(
      item,
    ),
    MLFlowModelJobOutput item => CommandJobOutputsUnionAsMLFlowModelJobOutput(
      item,
    ),
    MLTableJobOutput item => CommandJobOutputsUnionAsMLTableJobOutput(item),
    TritonModelJobOutput item => CommandJobOutputsUnionAsTritonModelJobOutput(
      item,
    ),
    UriFileJobOutput item => CommandJobOutputsUnionAsUriFileJobOutput(item),
    UriFolderJobOutput item => CommandJobOutputsUnionAsUriFolderJobOutput(item),
    Map map => pulumi.decodeObject(map, CommandJobOutputsUnion.fromMap),
    _ => throw FormatException('Invalid CommandJobOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' => CommandJobOutputsUnionAsCustomModelJobOutput(
      CustomModelJobOutput.fromMap(map),
    ),
    'mlflow_model' => CommandJobOutputsUnionAsMLFlowModelJobOutput(
      MLFlowModelJobOutput.fromMap(map),
    ),
    'mltable' => CommandJobOutputsUnionAsMLTableJobOutput(
      MLTableJobOutput.fromMap(map),
    ),
    'triton_model' => CommandJobOutputsUnionAsTritonModelJobOutput(
      TritonModelJobOutput.fromMap(map),
    ),
    'uri_file' => CommandJobOutputsUnionAsUriFileJobOutput(
      UriFileJobOutput.fromMap(map),
    ),
    'uri_folder' => CommandJobOutputsUnionAsUriFolderJobOutput(
      UriFolderJobOutput.fromMap(map),
    ),
    _ => throw FormatException('Unknown CommandJobOutputsUnion discriminator'),
  };
}

final class const CommandJobOutputsUnionAsCustomModelJobOutput(
  final CustomModelJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const CommandJobOutputsUnionAsMLFlowModelJobOutput(
  final MLFlowModelJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const CommandJobOutputsUnionAsMLTableJobOutput(
  final MLTableJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const CommandJobOutputsUnionAsTritonModelJobOutput(
  final TritonModelJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const CommandJobOutputsUnionAsUriFileJobOutput(
  final UriFileJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const CommandJobOutputsUnionAsUriFolderJobOutput(
  final UriFolderJobOutput value,
) extends CommandJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}
