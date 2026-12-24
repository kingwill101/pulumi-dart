import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token_response.dart';
import 'custom_model_job_input_response.dart';
import 'custom_model_job_output_response.dart';
import 'job_service_response.dart';
import 'literal_job_input_response.dart';
import 'managed_identity_response.dart';
import 'mlflow_model_job_input_response.dart';
import 'mlflow_model_job_output_response.dart';
import 'mltable_job_input_response.dart';
import 'mltable_job_output_response.dart';
import 'notification_setting_response.dart';
import 'triton_model_job_input_response.dart';
import 'triton_model_job_output_response.dart';
import 'uri_file_job_input_response.dart';
import 'uri_file_job_output_response.dart';
import 'uri_folder_job_input_response.dart';
import 'uri_folder_job_output_response.dart';
import 'user_identity_response.dart';

/// Pipeline Job definition: defines generic to MFE attributes.
class PipelineJobResponse {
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
  final pulumi.Input<NotificationSettingResponse?>? notificationSetting;

  /// Outputs for the pipeline job
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobServiceResponse>?>? services;

  /// Pipeline settings, for things like ContinueRunOnStepFailure etc.
  final pulumi.Input<dynamic>? settings;

  /// ARM resource ID of source job.
  final pulumi.Input<String?>? sourceJobId;

  /// Status of the job.
  final pulumi.Input<String> status;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [PipelineJobResponse].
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
  /// [status] Status of the job.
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
    required this.status,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [identity].
  pulumi.Output<PipelineJobResponseIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<PipelineJobResponseIdentityUnion?>(
            input,
            (value) => value == null
                ? null
                : PipelineJobResponseIdentityUnion.fromValue(value),
          ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, PipelineJobResponseInputsUnion>?>?
  get inputsValue =>
      inputs?.toOutput().apply<Map<String, PipelineJobResponseInputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, PipelineJobResponseInputsUnion>>(
              value,
              (items) => pulumi.decodeMap<PipelineJobResponseInputsUnion>(
                items,
                PipelineJobResponseInputsUnion.fromValue,
              ),
            ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, PipelineJobResponseOutputsUnion>?>?
  get outputsValue =>
      outputs?.toOutput().apply<Map<String, PipelineJobResponseOutputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, PipelineJobResponseOutputsUnion>>(
              value,
              (items) => pulumi.decodeMap<PipelineJobResponseOutputsUnion>(
                items,
                PipelineJobResponseOutputsUnion.fromValue,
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
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'properties': ?properties,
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
      'settings': ?settings,
      'sourceJobId': ?sourceJobId,
      'status': status,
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
        NotificationSettingResponse.fromMap,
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
        (value) => pulumi.decodeObjectMap(value, JobServiceResponse.fromMap),
      ),
      settings: pulumi.decodeOptionalInput(map['settings'], (value) => value),
      sourceJobId: pulumi.decodeOptionalInput(
        map['sourceJobId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'identityType' wire property.
sealed class PipelineJobResponseIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobResponseIdentityUnion item => item,
    AmlTokenResponse item => PipelineJobResponseIdentityUnionAsAmlTokenResponse(
      item,
    ),
    ManagedIdentityResponse item =>
      PipelineJobResponseIdentityUnionAsManagedIdentityResponse(item),
    UserIdentityResponse item =>
      PipelineJobResponseIdentityUnionAsUserIdentityResponse(item),
    Map map => pulumi.decodeObject(
      map,
      PipelineJobResponseIdentityUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PipelineJobResponseIdentityUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => PipelineJobResponseIdentityUnionAsAmlTokenResponse(
      AmlTokenResponse.fromMap(map),
    ),
    'Managed' => PipelineJobResponseIdentityUnionAsManagedIdentityResponse(
      ManagedIdentityResponse.fromMap(map),
    ),
    'UserIdentity' => PipelineJobResponseIdentityUnionAsUserIdentityResponse(
      UserIdentityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PipelineJobResponseIdentityUnion discriminator',
    ),
  };
}

final class const PipelineJobResponseIdentityUnionAsAmlTokenResponse(
  final AmlTokenResponse value,
) extends PipelineJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseIdentityUnionAsManagedIdentityResponse(
  final ManagedIdentityResponse value,
) extends PipelineJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const PipelineJobResponseIdentityUnionAsUserIdentityResponse(
  final UserIdentityResponse value,
) extends PipelineJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class PipelineJobResponseInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobResponseInputsUnion item => item,
    CustomModelJobInputResponse item =>
      PipelineJobResponseInputsUnionAsCustomModelJobInputResponse(item),
    LiteralJobInputResponse item =>
      PipelineJobResponseInputsUnionAsLiteralJobInputResponse(item),
    MLFlowModelJobInputResponse item =>
      PipelineJobResponseInputsUnionAsMLFlowModelJobInputResponse(item),
    MLTableJobInputResponse item =>
      PipelineJobResponseInputsUnionAsMLTableJobInputResponse(item),
    TritonModelJobInputResponse item =>
      PipelineJobResponseInputsUnionAsTritonModelJobInputResponse(item),
    UriFileJobInputResponse item =>
      PipelineJobResponseInputsUnionAsUriFileJobInputResponse(item),
    UriFolderJobInputResponse item =>
      PipelineJobResponseInputsUnionAsUriFolderJobInputResponse(item),
    Map map => pulumi.decodeObject(map, PipelineJobResponseInputsUnion.fromMap),
    _ => throw FormatException('Invalid PipelineJobResponseInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' =>
      PipelineJobResponseInputsUnionAsCustomModelJobInputResponse(
        CustomModelJobInputResponse.fromMap(map),
      ),
    'literal' => PipelineJobResponseInputsUnionAsLiteralJobInputResponse(
      LiteralJobInputResponse.fromMap(map),
    ),
    'mlflow_model' =>
      PipelineJobResponseInputsUnionAsMLFlowModelJobInputResponse(
        MLFlowModelJobInputResponse.fromMap(map),
      ),
    'mltable' => PipelineJobResponseInputsUnionAsMLTableJobInputResponse(
      MLTableJobInputResponse.fromMap(map),
    ),
    'triton_model' =>
      PipelineJobResponseInputsUnionAsTritonModelJobInputResponse(
        TritonModelJobInputResponse.fromMap(map),
      ),
    'uri_file' => PipelineJobResponseInputsUnionAsUriFileJobInputResponse(
      UriFileJobInputResponse.fromMap(map),
    ),
    'uri_folder' => PipelineJobResponseInputsUnionAsUriFolderJobInputResponse(
      UriFolderJobInputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PipelineJobResponseInputsUnion discriminator',
    ),
  };
}

final class const PipelineJobResponseInputsUnionAsCustomModelJobInputResponse(
  final CustomModelJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseInputsUnionAsLiteralJobInputResponse(
  final LiteralJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const PipelineJobResponseInputsUnionAsMLFlowModelJobInputResponse(
  final MLFlowModelJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseInputsUnionAsMLTableJobInputResponse(
  final MLTableJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const PipelineJobResponseInputsUnionAsTritonModelJobInputResponse(
  final TritonModelJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseInputsUnionAsUriFileJobInputResponse(
  final UriFileJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseInputsUnionAsUriFolderJobInputResponse(
  final UriFolderJobInputResponse value,
) extends PipelineJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class PipelineJobResponseOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PipelineJobResponseOutputsUnion item => item,
    CustomModelJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsCustomModelJobOutputResponse(item),
    MLFlowModelJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(item),
    MLTableJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsMLTableJobOutputResponse(item),
    TritonModelJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsTritonModelJobOutputResponse(item),
    UriFileJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsUriFileJobOutputResponse(item),
    UriFolderJobOutputResponse item =>
      PipelineJobResponseOutputsUnionAsUriFolderJobOutputResponse(item),
    Map map => pulumi.decodeObject(
      map,
      PipelineJobResponseOutputsUnion.fromMap,
    ),
    _ => throw FormatException('Invalid PipelineJobResponseOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' =>
      PipelineJobResponseOutputsUnionAsCustomModelJobOutputResponse(
        CustomModelJobOutputResponse.fromMap(map),
      ),
    'mlflow_model' =>
      PipelineJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
        MLFlowModelJobOutputResponse.fromMap(map),
      ),
    'mltable' => PipelineJobResponseOutputsUnionAsMLTableJobOutputResponse(
      MLTableJobOutputResponse.fromMap(map),
    ),
    'triton_model' =>
      PipelineJobResponseOutputsUnionAsTritonModelJobOutputResponse(
        TritonModelJobOutputResponse.fromMap(map),
      ),
    'uri_file' => PipelineJobResponseOutputsUnionAsUriFileJobOutputResponse(
      UriFileJobOutputResponse.fromMap(map),
    ),
    'uri_folder' => PipelineJobResponseOutputsUnionAsUriFolderJobOutputResponse(
      UriFolderJobOutputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PipelineJobResponseOutputsUnion discriminator',
    ),
  };
}

final class const PipelineJobResponseOutputsUnionAsCustomModelJobOutputResponse(
  final CustomModelJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
  final MLFlowModelJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseOutputsUnionAsMLTableJobOutputResponse(
  final MLTableJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseOutputsUnionAsTritonModelJobOutputResponse(
  final TritonModelJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseOutputsUnionAsUriFileJobOutputResponse(
  final UriFileJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const PipelineJobResponseOutputsUnionAsUriFolderJobOutputResponse(
  final UriFolderJobOutputResponse value,
) extends PipelineJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}
