import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token_response.dart';
import 'classification_response.dart';
import 'custom_model_job_output_response.dart';
import 'forecasting_response.dart';
import 'image_classification_multilabel_response.dart';
import 'image_classification_response.dart';
import 'image_instance_segmentation_response.dart';
import 'image_object_detection_response.dart';
import 'job_resource_configuration_response.dart';
import 'job_service_response.dart';
import 'managed_identity_response.dart';
import 'mlflow_model_job_output_response.dart';
import 'mltable_job_output_response.dart';
import 'notification_setting_response.dart';
import 'queue_settings_response.dart';
import 'regression_response.dart';
import 'text_classification_multilabel_response.dart';
import 'text_classification_response.dart';
import 'text_ner_response.dart';
import 'triton_model_job_output_response.dart';
import 'uri_file_job_output_response.dart';
import 'uri_folder_job_output_response.dart';
import 'user_identity_response.dart';

/// AutoMLJob class.
/// Use this class for executing AutoML tasks like Classification/Regression etc.
/// See TaskType enum for all the tasks supported.
class AutoMLJobResponse {
  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// The ARM resource ID of the Environment specification for the job.
  /// This is optional value to provide, if not provided, AutoML will default this to Production AutoML curated environment version when running the job.
  final pulumi.Input<String?>? environmentId;

  /// Environment variables included in the job.
  final pulumi.Input<Map<String, String>?>? environmentVariables;

  /// The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  final pulumi.Input<String?>? experimentName;

  /// Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// Defaults to AmlToken if null.
  final pulumi.Input<dynamic>? identity;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Enum to determine the type of job.
  /// Expected value is 'AutoML'.
  final pulumi.Input<String> jobType;

  /// Notification setting for the job
  final pulumi.Input<NotificationSettingResponse?>? notificationSetting;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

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

  /// [Required] This represents scenario which can be one of Tables/NLP/Image
  final pulumi.Input<dynamic> taskDetails;

  /// Creates a new [AutoMLJobResponse].
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [environmentId] The ARM resource ID of the Environment specification for the job.
  /// [environmentVariables] Environment variables included in the job.
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [isArchived] Is the asset archived?
  /// [jobType] Enum to determine the type of job.
  /// [notificationSetting] Notification setting for the job
  /// [outputs] Mapping of output data bindings used in the job.
  /// [properties] The asset property dictionary.
  /// [queueSettings] Queue settings for the job
  /// [resources] Compute Resource configuration for the job.
  /// [services] List of JobEndpoints.
  /// [status] Status of the job.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  /// [taskDetails] [Required] This represents scenario which can be one of Tables/NLP/Image
  new({
    this.componentId,
    this.computeId,
    this.description,
    this.displayName,
    this.environmentId,
    this.environmentVariables,
    pulumi.Input<String?>? experimentName,
    this.identity,
    pulumi.Input<bool?>? isArchived,
    required this.jobType,
    this.notificationSetting,
    this.outputs,
    this.properties,
    this.queueSettings,
    this.resources,
    this.services,
    required this.status,
    this.tags,
    required this.taskDetails,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [identity].
  pulumi.Output<AutoMLJobResponseIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<AutoMLJobResponseIdentityUnion?>(
          input,
          (value) => value == null
              ? null
              : AutoMLJobResponseIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [outputs].
  pulumi.Output<Map<String, AutoMLJobResponseOutputsUnion>?>?
  get outputsValue =>
      outputs?.toOutput().apply<Map<String, AutoMLJobResponseOutputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, AutoMLJobResponseOutputsUnion>>(
              value,
              (items) => pulumi.decodeMap<AutoMLJobResponseOutputsUnion>(
                items,
                AutoMLJobResponseOutputsUnion.fromValue,
              ),
            ),
      );

  /// Typed view of [taskDetails].
  pulumi.Output<AutoMLJobResponseTaskDetailsUnion> get taskDetailsValue =>
      pulumi.decodeUnionInput<AutoMLJobResponseTaskDetailsUnion>(
        taskDetails,
        AutoMLJobResponseTaskDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'computeId': ?computeId,
      'description': ?description,
      'displayName': ?displayName,
      'environmentId': ?environmentId,
      'environmentVariables': ?environmentVariables,
      'experimentName': ?experimentName,
      'identity': ?identity,
      'isArchived': ?isArchived,
      'jobType': jobType,
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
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
      'taskDetails': taskDetails,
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
      identity: pulumi.decodeOptionalInput(map['identity'], (value) => value),
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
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
      taskDetails: pulumi.decodeInput(map['taskDetails'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'identityType' wire property.
sealed class AutoMLJobResponseIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobResponseIdentityUnion item => item,
    AmlTokenResponse item => AutoMLJobResponseIdentityUnionAsAmlTokenResponse(
      item,
    ),
    ManagedIdentityResponse item =>
      AutoMLJobResponseIdentityUnionAsManagedIdentityResponse(item),
    UserIdentityResponse item =>
      AutoMLJobResponseIdentityUnionAsUserIdentityResponse(item),
    Map map => pulumi.decodeObject(map, AutoMLJobResponseIdentityUnion.fromMap),
    _ => throw FormatException('Invalid AutoMLJobResponseIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => AutoMLJobResponseIdentityUnionAsAmlTokenResponse(
      AmlTokenResponse.fromMap(map),
    ),
    'Managed' => AutoMLJobResponseIdentityUnionAsManagedIdentityResponse(
      ManagedIdentityResponse.fromMap(map),
    ),
    'UserIdentity' => AutoMLJobResponseIdentityUnionAsUserIdentityResponse(
      UserIdentityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AutoMLJobResponseIdentityUnion discriminator',
    ),
  };
}

final class const AutoMLJobResponseIdentityUnionAsAmlTokenResponse(
  final AmlTokenResponse value,
) extends AutoMLJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseIdentityUnionAsManagedIdentityResponse(
  final ManagedIdentityResponse value,
) extends AutoMLJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const AutoMLJobResponseIdentityUnionAsUserIdentityResponse(
  final UserIdentityResponse value,
) extends AutoMLJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class AutoMLJobResponseOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobResponseOutputsUnion item => item,
    CustomModelJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsCustomModelJobOutputResponse(item),
    MLFlowModelJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(item),
    MLTableJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsMLTableJobOutputResponse(item),
    TritonModelJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsTritonModelJobOutputResponse(item),
    UriFileJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsUriFileJobOutputResponse(item),
    UriFolderJobOutputResponse item =>
      AutoMLJobResponseOutputsUnionAsUriFolderJobOutputResponse(item),
    Map map => pulumi.decodeObject(map, AutoMLJobResponseOutputsUnion.fromMap),
    _ => throw FormatException('Invalid AutoMLJobResponseOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' =>
      AutoMLJobResponseOutputsUnionAsCustomModelJobOutputResponse(
        CustomModelJobOutputResponse.fromMap(map),
      ),
    'mlflow_model' =>
      AutoMLJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
        MLFlowModelJobOutputResponse.fromMap(map),
      ),
    'mltable' => AutoMLJobResponseOutputsUnionAsMLTableJobOutputResponse(
      MLTableJobOutputResponse.fromMap(map),
    ),
    'triton_model' =>
      AutoMLJobResponseOutputsUnionAsTritonModelJobOutputResponse(
        TritonModelJobOutputResponse.fromMap(map),
      ),
    'uri_file' => AutoMLJobResponseOutputsUnionAsUriFileJobOutputResponse(
      UriFileJobOutputResponse.fromMap(map),
    ),
    'uri_folder' => AutoMLJobResponseOutputsUnionAsUriFolderJobOutputResponse(
      UriFolderJobOutputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AutoMLJobResponseOutputsUnion discriminator',
    ),
  };
}

final class const AutoMLJobResponseOutputsUnionAsCustomModelJobOutputResponse(
  final CustomModelJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
  final MLFlowModelJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseOutputsUnionAsMLTableJobOutputResponse(
  final MLTableJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseOutputsUnionAsTritonModelJobOutputResponse(
  final TritonModelJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseOutputsUnionAsUriFileJobOutputResponse(
  final UriFileJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseOutputsUnionAsUriFolderJobOutputResponse(
  final UriFolderJobOutputResponse value,
) extends AutoMLJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'taskType' wire property.
sealed class AutoMLJobResponseTaskDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobResponseTaskDetailsUnion item => item,
    ClassificationResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsClassificationResponse(item),
    ForecastingResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsForecastingResponse(item),
    ImageClassificationResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsImageClassificationResponse(item),
    ImageClassificationMultilabelResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsImageClassificationMultilabelResponse(
        item,
      ),
    ImageInstanceSegmentationResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsImageInstanceSegmentationResponse(
        item,
      ),
    ImageObjectDetectionResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsImageObjectDetectionResponse(item),
    RegressionResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsRegressionResponse(item),
    TextClassificationResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsTextClassificationResponse(item),
    TextClassificationMultilabelResponse item =>
      AutoMLJobResponseTaskDetailsUnionAsTextClassificationMultilabelResponse(
        item,
      ),
    TextNerResponse item => AutoMLJobResponseTaskDetailsUnionAsTextNerResponse(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      AutoMLJobResponseTaskDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AutoMLJobResponseTaskDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Classification' =>
      AutoMLJobResponseTaskDetailsUnionAsClassificationResponse(
        ClassificationResponse.fromMap(map),
      ),
    'Forecasting' => AutoMLJobResponseTaskDetailsUnionAsForecastingResponse(
      ForecastingResponse.fromMap(map),
    ),
    'ImageClassification' =>
      AutoMLJobResponseTaskDetailsUnionAsImageClassificationResponse(
        ImageClassificationResponse.fromMap(map),
      ),
    'ImageClassificationMultilabel' =>
      AutoMLJobResponseTaskDetailsUnionAsImageClassificationMultilabelResponse(
        ImageClassificationMultilabelResponse.fromMap(map),
      ),
    'ImageInstanceSegmentation' =>
      AutoMLJobResponseTaskDetailsUnionAsImageInstanceSegmentationResponse(
        ImageInstanceSegmentationResponse.fromMap(map),
      ),
    'ImageObjectDetection' =>
      AutoMLJobResponseTaskDetailsUnionAsImageObjectDetectionResponse(
        ImageObjectDetectionResponse.fromMap(map),
      ),
    'Regression' => AutoMLJobResponseTaskDetailsUnionAsRegressionResponse(
      RegressionResponse.fromMap(map),
    ),
    'TextClassification' =>
      AutoMLJobResponseTaskDetailsUnionAsTextClassificationResponse(
        TextClassificationResponse.fromMap(map),
      ),
    'TextClassificationMultilabel' =>
      AutoMLJobResponseTaskDetailsUnionAsTextClassificationMultilabelResponse(
        TextClassificationMultilabelResponse.fromMap(map),
      ),
    'TextNER' => AutoMLJobResponseTaskDetailsUnionAsTextNerResponse(
      TextNerResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AutoMLJobResponseTaskDetailsUnion discriminator',
    ),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsClassificationResponse(
  final ClassificationResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Classification',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsForecastingResponse(
  final ForecastingResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'Forecasting', ...value.toMap()};
}

final class const AutoMLJobResponseTaskDetailsUnionAsImageClassificationResponse(
  final ImageClassificationResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageClassification',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsImageClassificationMultilabelResponse(
  final ImageClassificationMultilabelResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageClassificationMultilabel',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsImageInstanceSegmentationResponse(
  final ImageInstanceSegmentationResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageInstanceSegmentation',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsImageObjectDetectionResponse(
  final ImageObjectDetectionResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageObjectDetection',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsRegressionResponse(
  final RegressionResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'Regression', ...value.toMap()};
}

final class const AutoMLJobResponseTaskDetailsUnionAsTextClassificationResponse(
  final TextClassificationResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'TextClassification',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsTextClassificationMultilabelResponse(
  final TextClassificationMultilabelResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'TextClassificationMultilabel',
    ...value.toMap(),
  };
}

final class const AutoMLJobResponseTaskDetailsUnionAsTextNerResponse(
  final TextNerResponse value,
) extends AutoMLJobResponseTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'TextNER', ...value.toMap()};
}
