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
import 'queue_settings_response.dart';
import 'spark_job_python_entry_response.dart';
import 'spark_job_scala_entry_response.dart';
import 'spark_resource_configuration_response.dart';
import 'triton_model_job_input_response.dart';
import 'triton_model_job_output_response.dart';
import 'uri_file_job_input_response.dart';
import 'uri_file_job_output_response.dart';
import 'uri_folder_job_input_response.dart';
import 'uri_folder_job_output_response.dart';
import 'user_identity_response.dart';

/// Spark job definition.
class SparkJobResponse {
  /// Archive files used in the job.
  final pulumi.Input<List<String>?>? archives;

  /// Arguments for the job.
  final pulumi.Input<String?>? args;

  /// [Required] arm-id of the code asset.
  final pulumi.Input<String> codeId;

  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// Spark configured properties.
  final pulumi.Input<Map<String, String>?>? conf;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// [Required] The entry to execute on startup of the job.
  final pulumi.Input<dynamic> entry;

  /// The ARM resource ID of the Environment specification for the job.
  final pulumi.Input<String?>? environmentId;

  /// Environment variables included in the job.
  final pulumi.Input<Map<String, String>?>? environmentVariables;

  /// The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  final pulumi.Input<String?>? experimentName;

  /// Files used in the job.
  final pulumi.Input<List<String>?>? files;

  /// Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// Defaults to AmlToken if null.
  final pulumi.Input<dynamic>? identity;

  /// Mapping of input data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? inputs;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Jar files used in the job.
  final pulumi.Input<List<String>?>? jars;

  /// Enum to determine the type of job.
  /// Expected value is 'Spark'.
  final pulumi.Input<String> jobType;

  /// Notification setting for the job
  final pulumi.Input<NotificationSettingResponse?>? notificationSetting;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Python files used in the job.
  final pulumi.Input<List<String>?>? pyFiles;

  /// Queue settings for the job
  final pulumi.Input<QueueSettingsResponse?>? queueSettings;

  /// Compute Resource configuration for the job.
  final pulumi.Input<SparkResourceConfigurationResponse?>? resources;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobServiceResponse>?>? services;

  /// Status of the job.
  final pulumi.Input<String> status;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [SparkJobResponse].
  /// [archives] Archive files used in the job.
  /// [args] Arguments for the job.
  /// [codeId] [Required] arm-id of the code asset.
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [conf] Spark configured properties.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [entry] [Required] The entry to execute on startup of the job.
  /// [environmentId] The ARM resource ID of the Environment specification for the job.
  /// [environmentVariables] Environment variables included in the job.
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [files] Files used in the job.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [inputs] Mapping of input data bindings used in the job.
  /// [isArchived] Is the asset archived?
  /// [jars] Jar files used in the job.
  /// [jobType] Enum to determine the type of job.
  /// [notificationSetting] Notification setting for the job
  /// [outputs] Mapping of output data bindings used in the job.
  /// [properties] The asset property dictionary.
  /// [pyFiles] Python files used in the job.
  /// [queueSettings] Queue settings for the job
  /// [resources] Compute Resource configuration for the job.
  /// [services] List of JobEndpoints.
  /// [status] Status of the job.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.archives,
    this.args,
    required this.codeId,
    this.componentId,
    this.computeId,
    this.conf,
    this.description,
    this.displayName,
    required this.entry,
    this.environmentId,
    this.environmentVariables,
    pulumi.Input<String?>? experimentName,
    this.files,
    this.identity,
    this.inputs,
    pulumi.Input<bool?>? isArchived,
    this.jars,
    required this.jobType,
    this.notificationSetting,
    this.outputs,
    this.properties,
    this.pyFiles,
    this.queueSettings,
    this.resources,
    this.services,
    required this.status,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [entry].
  pulumi.Output<SparkJobResponseEntryUnion> get entryValue =>
      pulumi.decodeUnionInput<SparkJobResponseEntryUnion>(
        entry,
        SparkJobResponseEntryUnion.fromValue,
      );

  /// Typed view of [identity].
  pulumi.Output<SparkJobResponseIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<SparkJobResponseIdentityUnion?>(
          input,
          (value) => value == null
              ? null
              : SparkJobResponseIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, SparkJobResponseInputsUnion>?>? get inputsValue =>
      inputs?.toOutput().apply<Map<String, SparkJobResponseInputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, SparkJobResponseInputsUnion>>(
              value,
              (items) => pulumi.decodeMap<SparkJobResponseInputsUnion>(
                items,
                SparkJobResponseInputsUnion.fromValue,
              ),
            ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, SparkJobResponseOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, SparkJobResponseOutputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, SparkJobResponseOutputsUnion>>(
              value,
              (items) => pulumi.decodeMap<SparkJobResponseOutputsUnion>(
                items,
                SparkJobResponseOutputsUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archives': ?archives,
      'args': ?args,
      'codeId': codeId,
      'componentId': ?componentId,
      'computeId': ?computeId,
      'conf': ?conf,
      'description': ?description,
      'displayName': ?displayName,
      'entry': entry,
      'environmentId': ?environmentId,
      'environmentVariables': ?environmentVariables,
      'experimentName': ?experimentName,
      'files': ?files,
      'identity': ?identity,
      'inputs': ?inputs,
      'isArchived': ?isArchived,
      'jars': ?jars,
      'jobType': jobType,
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'properties': ?properties,
      'pyFiles': ?pyFiles,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettingsResponse,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            SparkResourceConfigurationResponse,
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
      archives: pulumi.decodeOptionalInput(
        map['archives'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      args: pulumi.decodeOptionalInput(map['args'], pulumi.decodeString),
      codeId: pulumi.decodeInput(map['codeId'], pulumi.decodeString),
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      computeId: pulumi.decodeOptionalInput(
        map['computeId'],
        pulumi.decodeString,
      ),
      conf: pulumi.decodeOptionalInput(
        map['conf'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entry: pulumi.decodeInput(map['entry'], (value) => value),
      environmentId: pulumi.decodeOptionalInput(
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
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      jars: pulumi.decodeOptionalInput(
        map['jars'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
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
      pyFiles: pulumi.decodeOptionalInput(
        map['pyFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queueSettings: pulumi.decodeOptionalObjectInput(
        map['queueSettings'],
        QueueSettingsResponse.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        SparkResourceConfigurationResponse.fromMap,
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

/// Typed variants selected by the 'sparkJobEntryType' wire property.
sealed class SparkJobResponseEntryUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobResponseEntryUnion item => item,
    SparkJobPythonEntryResponse item =>
      SparkJobResponseEntryUnionAsSparkJobPythonEntryResponse(item),
    SparkJobScalaEntryResponse item =>
      SparkJobResponseEntryUnionAsSparkJobScalaEntryResponse(item),
    Map map => pulumi.decodeObject(map, SparkJobResponseEntryUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobResponseEntryUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['sparkJobEntryType']) {
        'SparkJobPythonEntry' =>
          SparkJobResponseEntryUnionAsSparkJobPythonEntryResponse(
            SparkJobPythonEntryResponse.fromMap(map),
          ),
        'SparkJobScalaEntry' =>
          SparkJobResponseEntryUnionAsSparkJobScalaEntryResponse(
            SparkJobScalaEntryResponse.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown SparkJobResponseEntryUnion discriminator',
        ),
      };
}

final class const SparkJobResponseEntryUnionAsSparkJobPythonEntryResponse(
  final SparkJobPythonEntryResponse value,
) extends SparkJobResponseEntryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sparkJobEntryType': 'SparkJobPythonEntry',
    ...value.toMap(),
  };
}

final class const SparkJobResponseEntryUnionAsSparkJobScalaEntryResponse(
  final SparkJobScalaEntryResponse value,
) extends SparkJobResponseEntryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sparkJobEntryType': 'SparkJobScalaEntry',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class SparkJobResponseIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobResponseIdentityUnion item => item,
    AmlTokenResponse item => SparkJobResponseIdentityUnionAsAmlTokenResponse(
      item,
    ),
    ManagedIdentityResponse item =>
      SparkJobResponseIdentityUnionAsManagedIdentityResponse(item),
    UserIdentityResponse item =>
      SparkJobResponseIdentityUnionAsUserIdentityResponse(item),
    Map map => pulumi.decodeObject(map, SparkJobResponseIdentityUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobResponseIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => SparkJobResponseIdentityUnionAsAmlTokenResponse(
      AmlTokenResponse.fromMap(map),
    ),
    'Managed' => SparkJobResponseIdentityUnionAsManagedIdentityResponse(
      ManagedIdentityResponse.fromMap(map),
    ),
    'UserIdentity' => SparkJobResponseIdentityUnionAsUserIdentityResponse(
      UserIdentityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SparkJobResponseIdentityUnion discriminator',
    ),
  };
}

final class const SparkJobResponseIdentityUnionAsAmlTokenResponse(
  final AmlTokenResponse value,
) extends SparkJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const SparkJobResponseIdentityUnionAsManagedIdentityResponse(
  final ManagedIdentityResponse value,
) extends SparkJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const SparkJobResponseIdentityUnionAsUserIdentityResponse(
  final UserIdentityResponse value,
) extends SparkJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class SparkJobResponseInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobResponseInputsUnion item => item,
    CustomModelJobInputResponse item =>
      SparkJobResponseInputsUnionAsCustomModelJobInputResponse(item),
    LiteralJobInputResponse item =>
      SparkJobResponseInputsUnionAsLiteralJobInputResponse(item),
    MLFlowModelJobInputResponse item =>
      SparkJobResponseInputsUnionAsMLFlowModelJobInputResponse(item),
    MLTableJobInputResponse item =>
      SparkJobResponseInputsUnionAsMLTableJobInputResponse(item),
    TritonModelJobInputResponse item =>
      SparkJobResponseInputsUnionAsTritonModelJobInputResponse(item),
    UriFileJobInputResponse item =>
      SparkJobResponseInputsUnionAsUriFileJobInputResponse(item),
    UriFolderJobInputResponse item =>
      SparkJobResponseInputsUnionAsUriFolderJobInputResponse(item),
    Map map => pulumi.decodeObject(map, SparkJobResponseInputsUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobResponseInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => SparkJobResponseInputsUnionAsCustomModelJobInputResponse(
      CustomModelJobInputResponse.fromMap(map),
    ),
    'literal' => SparkJobResponseInputsUnionAsLiteralJobInputResponse(
      LiteralJobInputResponse.fromMap(map),
    ),
    'mlflow_model' => SparkJobResponseInputsUnionAsMLFlowModelJobInputResponse(
      MLFlowModelJobInputResponse.fromMap(map),
    ),
    'mltable' => SparkJobResponseInputsUnionAsMLTableJobInputResponse(
      MLTableJobInputResponse.fromMap(map),
    ),
    'triton_model' => SparkJobResponseInputsUnionAsTritonModelJobInputResponse(
      TritonModelJobInputResponse.fromMap(map),
    ),
    'uri_file' => SparkJobResponseInputsUnionAsUriFileJobInputResponse(
      UriFileJobInputResponse.fromMap(map),
    ),
    'uri_folder' => SparkJobResponseInputsUnionAsUriFolderJobInputResponse(
      UriFolderJobInputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SparkJobResponseInputsUnion discriminator',
    ),
  };
}

final class const SparkJobResponseInputsUnionAsCustomModelJobInputResponse(
  final CustomModelJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseInputsUnionAsLiteralJobInputResponse(
  final LiteralJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const SparkJobResponseInputsUnionAsMLFlowModelJobInputResponse(
  final MLFlowModelJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseInputsUnionAsMLTableJobInputResponse(
  final MLTableJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const SparkJobResponseInputsUnionAsTritonModelJobInputResponse(
  final TritonModelJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseInputsUnionAsUriFileJobInputResponse(
  final UriFileJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SparkJobResponseInputsUnionAsUriFolderJobInputResponse(
  final UriFolderJobInputResponse value,
) extends SparkJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class SparkJobResponseOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobResponseOutputsUnion item => item,
    CustomModelJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsCustomModelJobOutputResponse(item),
    MLFlowModelJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(item),
    MLTableJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsMLTableJobOutputResponse(item),
    TritonModelJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsTritonModelJobOutputResponse(item),
    UriFileJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsUriFileJobOutputResponse(item),
    UriFolderJobOutputResponse item =>
      SparkJobResponseOutputsUnionAsUriFolderJobOutputResponse(item),
    Map map => pulumi.decodeObject(map, SparkJobResponseOutputsUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobResponseOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' =>
      SparkJobResponseOutputsUnionAsCustomModelJobOutputResponse(
        CustomModelJobOutputResponse.fromMap(map),
      ),
    'mlflow_model' =>
      SparkJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
        MLFlowModelJobOutputResponse.fromMap(map),
      ),
    'mltable' => SparkJobResponseOutputsUnionAsMLTableJobOutputResponse(
      MLTableJobOutputResponse.fromMap(map),
    ),
    'triton_model' =>
      SparkJobResponseOutputsUnionAsTritonModelJobOutputResponse(
        TritonModelJobOutputResponse.fromMap(map),
      ),
    'uri_file' => SparkJobResponseOutputsUnionAsUriFileJobOutputResponse(
      UriFileJobOutputResponse.fromMap(map),
    ),
    'uri_folder' => SparkJobResponseOutputsUnionAsUriFolderJobOutputResponse(
      UriFolderJobOutputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SparkJobResponseOutputsUnion discriminator',
    ),
  };
}

final class const SparkJobResponseOutputsUnionAsCustomModelJobOutputResponse(
  final CustomModelJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
  final MLFlowModelJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseOutputsUnionAsMLTableJobOutputResponse(
  final MLTableJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const SparkJobResponseOutputsUnionAsTritonModelJobOutputResponse(
  final TritonModelJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SparkJobResponseOutputsUnionAsUriFileJobOutputResponse(
  final UriFileJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SparkJobResponseOutputsUnionAsUriFolderJobOutputResponse(
  final UriFolderJobOutputResponse value,
) extends SparkJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}
