import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'custom_model_job_input.dart';
import 'custom_model_job_output.dart';
import 'job_service.dart';
import 'literal_job_input.dart';
import 'managed_identity.dart';
import 'mlflow_model_job_input.dart';
import 'mlflow_model_job_output.dart';
import 'mltable_job_input.dart';
import 'mltable_job_output.dart';
import 'notification_setting.dart';
import 'triton_model_job_input.dart';
import 'triton_model_job_output.dart';
import 'uri_file_job_input.dart';
import 'uri_file_job_output.dart';
import 'uri_folder_job_input.dart';
import 'uri_folder_job_output.dart';
import 'user_identity.dart';

/// Pipeline Job definition: defines generic to MFE attributes.
class PipelineJob {
  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  final pulumi.Input<String?>? experimentName;

  /// Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// Defaults to AmlToken if null.
  final pulumi.Input<dynamic>? identity;

  /// Inputs for the pipeline job.
  final pulumi.Input<Map<String, dynamic>?>? inputs;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Enum to determine the type of job.
  /// Expected value is 'Pipeline'.
  final pulumi.Input<String> jobType;

  /// Jobs construct the Pipeline Job.
  final pulumi.Input<Map<String, dynamic>?>? jobs;

  /// Notification setting for the job
  final pulumi.Input<NotificationSetting?>? notificationSetting;

  /// Outputs for the pipeline job
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobService>?>? services;

  /// Pipeline settings, for things like ContinueRunOnStepFailure etc.
  final pulumi.Input<dynamic>? settings;

  /// ARM resource ID of source job.
  final pulumi.Input<String?>? sourceJobId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [PipelineJob].
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [inputs] Inputs for the pipeline job.
  /// [isArchived] Is the asset archived?
  /// [jobType] Enum to determine the type of job.
  /// [jobs] Jobs construct the Pipeline Job.
  /// [notificationSetting] Notification setting for the job
  /// [outputs] Outputs for the pipeline job
  /// [properties] The asset property dictionary.
  /// [services] List of JobEndpoints.
  /// [settings] Pipeline settings, for things like ContinueRunOnStepFailure etc.
  /// [sourceJobId] ARM resource ID of source job.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.componentId,
    this.computeId,
    this.description,
    this.displayName,
    pulumi.Input<String?>? experimentName,
    this.identity,
    this.inputs,
    pulumi.Input<bool?>? isArchived,
    required this.jobType,
    this.jobs,
    this.notificationSetting,
    this.outputs,
    this.properties,
    this.services,
    this.settings,
    this.sourceJobId,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [identity].
  pulumi.Output<PipelineJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<PipelineJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : PipelineJobIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, PipelineJobInputsUnion>?>? get inputsValue =>
      inputs?.toOutput().apply<Map<String, PipelineJobInputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, PipelineJobInputsUnion>>(
          value,
          (items) => pulumi.decodeMap<PipelineJobInputsUnion>(
            items,
            PipelineJobInputsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, PipelineJobOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, PipelineJobOutputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, PipelineJobOutputsUnion>>(
          value,
          (items) => pulumi.decodeMap<PipelineJobOutputsUnion>(
            items,
            PipelineJobOutputsUnion.fromValue,
          ),
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'computeId': ?computeId,
      'description': ?description,
      'displayName': ?displayName,
      'experimentName': ?experimentName,
      'identity': ?identity,
      'inputs': ?inputs,
      'isArchived': ?isArchived,
      'jobType': jobType,
      'jobs': ?jobs,
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSetting,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'properties': ?properties,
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
      'settings': ?settings,
      'sourceJobId': ?sourceJobId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      jobs: pulumi.decodeOptionalInput(
        map['jobs'],
        (value) => pulumi.decodeMap(value, (value) => value),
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
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(value, JobService.fromMap),
      ),
      settings: pulumi.decodeOptionalInput(map['settings'], (value) => value),
      sourceJobId: pulumi.decodeOptionalInput(
        map['sourceJobId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'identityType' wire property.
sealed class PipelineJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobIdentityUnion item => item,
    AmlToken item => PipelineJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => PipelineJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => PipelineJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, PipelineJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid PipelineJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => PipelineJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => PipelineJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => PipelineJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PipelineJobIdentityUnion discriminator',
    ),
  };
}

final class const PipelineJobIdentityUnionAsAmlToken(final AmlToken value)
    extends PipelineJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const PipelineJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends PipelineJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const PipelineJobIdentityUnionAsUserIdentity(
  final UserIdentity value,
) extends PipelineJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class PipelineJobInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobInputsUnion item => item,
    CustomModelJobInput item => PipelineJobInputsUnionAsCustomModelJobInput(
      item,
    ),
    LiteralJobInput item => PipelineJobInputsUnionAsLiteralJobInput(item),
    MLFlowModelJobInput item => PipelineJobInputsUnionAsMLFlowModelJobInput(
      item,
    ),
    MLTableJobInput item => PipelineJobInputsUnionAsMLTableJobInput(item),
    TritonModelJobInput item => PipelineJobInputsUnionAsTritonModelJobInput(
      item,
    ),
    UriFileJobInput item => PipelineJobInputsUnionAsUriFileJobInput(item),
    UriFolderJobInput item => PipelineJobInputsUnionAsUriFolderJobInput(item),
    Map map => pulumi.decodeObject(map, PipelineJobInputsUnion.fromMap),
    _ => throw FormatException('Invalid PipelineJobInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => PipelineJobInputsUnionAsCustomModelJobInput(
      CustomModelJobInput.fromMap(map),
    ),
    'literal' => PipelineJobInputsUnionAsLiteralJobInput(
      LiteralJobInput.fromMap(map),
    ),
    'mlflow_model' => PipelineJobInputsUnionAsMLFlowModelJobInput(
      MLFlowModelJobInput.fromMap(map),
    ),
    'mltable' => PipelineJobInputsUnionAsMLTableJobInput(
      MLTableJobInput.fromMap(map),
    ),
    'triton_model' => PipelineJobInputsUnionAsTritonModelJobInput(
      TritonModelJobInput.fromMap(map),
    ),
    'uri_file' => PipelineJobInputsUnionAsUriFileJobInput(
      UriFileJobInput.fromMap(map),
    ),
    'uri_folder' => PipelineJobInputsUnionAsUriFolderJobInput(
      UriFolderJobInput.fromMap(map),
    ),
    _ => throw FormatException('Unknown PipelineJobInputsUnion discriminator'),
  };
}

final class const PipelineJobInputsUnionAsCustomModelJobInput(
  final CustomModelJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const PipelineJobInputsUnionAsLiteralJobInput(
  final LiteralJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const PipelineJobInputsUnionAsMLFlowModelJobInput(
  final MLFlowModelJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const PipelineJobInputsUnionAsMLTableJobInput(
  final MLTableJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const PipelineJobInputsUnionAsTritonModelJobInput(
  final TritonModelJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const PipelineJobInputsUnionAsUriFileJobInput(
  final UriFileJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const PipelineJobInputsUnionAsUriFolderJobInput(
  final UriFolderJobInput value,
) extends PipelineJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class PipelineJobOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobOutputsUnion item => item,
    CustomModelJobOutput item => PipelineJobOutputsUnionAsCustomModelJobOutput(
      item,
    ),
    MLFlowModelJobOutput item => PipelineJobOutputsUnionAsMLFlowModelJobOutput(
      item,
    ),
    MLTableJobOutput item => PipelineJobOutputsUnionAsMLTableJobOutput(item),
    TritonModelJobOutput item => PipelineJobOutputsUnionAsTritonModelJobOutput(
      item,
    ),
    UriFileJobOutput item => PipelineJobOutputsUnionAsUriFileJobOutput(item),
    UriFolderJobOutput item => PipelineJobOutputsUnionAsUriFolderJobOutput(
      item,
    ),
    Map map => pulumi.decodeObject(map, PipelineJobOutputsUnion.fromMap),
    _ => throw FormatException('Invalid PipelineJobOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' => PipelineJobOutputsUnionAsCustomModelJobOutput(
      CustomModelJobOutput.fromMap(map),
    ),
    'mlflow_model' => PipelineJobOutputsUnionAsMLFlowModelJobOutput(
      MLFlowModelJobOutput.fromMap(map),
    ),
    'mltable' => PipelineJobOutputsUnionAsMLTableJobOutput(
      MLTableJobOutput.fromMap(map),
    ),
    'triton_model' => PipelineJobOutputsUnionAsTritonModelJobOutput(
      TritonModelJobOutput.fromMap(map),
    ),
    'uri_file' => PipelineJobOutputsUnionAsUriFileJobOutput(
      UriFileJobOutput.fromMap(map),
    ),
    'uri_folder' => PipelineJobOutputsUnionAsUriFolderJobOutput(
      UriFolderJobOutput.fromMap(map),
    ),
    _ => throw FormatException('Unknown PipelineJobOutputsUnion discriminator'),
  };
}

final class const PipelineJobOutputsUnionAsCustomModelJobOutput(
  final CustomModelJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const PipelineJobOutputsUnionAsMLFlowModelJobOutput(
  final MLFlowModelJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const PipelineJobOutputsUnionAsMLTableJobOutput(
  final MLTableJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const PipelineJobOutputsUnionAsTritonModelJobOutput(
  final TritonModelJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const PipelineJobOutputsUnionAsUriFileJobOutput(
  final UriFileJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const PipelineJobOutputsUnionAsUriFolderJobOutput(
  final UriFolderJobOutput value,
) extends PipelineJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}
