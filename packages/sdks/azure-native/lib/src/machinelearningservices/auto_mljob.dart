import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'classification.dart';
import 'custom_model_job_output.dart';
import 'forecasting.dart';
import 'image_classification.dart';
import 'image_classification_multilabel.dart';
import 'image_instance_segmentation.dart';
import 'image_object_detection.dart';
import 'job_resource_configuration.dart';
import 'job_service.dart';
import 'managed_identity.dart';
import 'mlflow_model_job_output.dart';
import 'mltable_job_output.dart';
import 'notification_setting.dart';
import 'queue_settings.dart';
import 'regression.dart';
import 'text_classification.dart';
import 'text_classification_multilabel.dart';
import 'text_ner.dart';
import 'triton_model_job_output.dart';
import 'uri_file_job_output.dart';
import 'uri_folder_job_output.dart';
import 'user_identity.dart';

/// AutoMLJob class.
/// Use this class for executing AutoML tasks like Classification/Regression etc.
/// See TaskType enum for all the tasks supported.
class AutoMLJob {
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

  /// [Required] This represents scenario which can be one of Tables/NLP/Image
  final pulumi.Input<dynamic> taskDetails;

  /// Creates a new [AutoMLJob].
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
    this.tags,
    required this.taskDetails,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [identity].
  pulumi.Output<AutoMLJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<AutoMLJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : AutoMLJobIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [outputs].
  pulumi.Output<Map<String, AutoMLJobOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, AutoMLJobOutputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, AutoMLJobOutputsUnion>>(
          value,
          (items) => pulumi.decodeMap<AutoMLJobOutputsUnion>(
            items,
            AutoMLJobOutputsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [taskDetails].
  pulumi.Output<AutoMLJobTaskDetailsUnion> get taskDetailsValue =>
      pulumi.decodeUnionInput<AutoMLJobTaskDetailsUnion>(
        taskDetails,
        AutoMLJobTaskDetailsUnion.fromValue,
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
      taskDetails: pulumi.decodeInput(map['taskDetails'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'identityType' wire property.
sealed class AutoMLJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobIdentityUnion item => item,
    AmlToken item => AutoMLJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => AutoMLJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => AutoMLJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, AutoMLJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid AutoMLJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => AutoMLJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => AutoMLJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => AutoMLJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException('Unknown AutoMLJobIdentityUnion discriminator'),
  };
}

final class const AutoMLJobIdentityUnionAsAmlToken(final AmlToken value)
    extends AutoMLJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const AutoMLJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends AutoMLJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const AutoMLJobIdentityUnionAsUserIdentity(final UserIdentity value)
    extends AutoMLJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class AutoMLJobOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobOutputsUnion item => item,
    CustomModelJobOutput item => AutoMLJobOutputsUnionAsCustomModelJobOutput(
      item,
    ),
    MLFlowModelJobOutput item => AutoMLJobOutputsUnionAsMLFlowModelJobOutput(
      item,
    ),
    MLTableJobOutput item => AutoMLJobOutputsUnionAsMLTableJobOutput(item),
    TritonModelJobOutput item => AutoMLJobOutputsUnionAsTritonModelJobOutput(
      item,
    ),
    UriFileJobOutput item => AutoMLJobOutputsUnionAsUriFileJobOutput(item),
    UriFolderJobOutput item => AutoMLJobOutputsUnionAsUriFolderJobOutput(item),
    Map map => pulumi.decodeObject(map, AutoMLJobOutputsUnion.fromMap),
    _ => throw FormatException('Invalid AutoMLJobOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' => AutoMLJobOutputsUnionAsCustomModelJobOutput(
      CustomModelJobOutput.fromMap(map),
    ),
    'mlflow_model' => AutoMLJobOutputsUnionAsMLFlowModelJobOutput(
      MLFlowModelJobOutput.fromMap(map),
    ),
    'mltable' => AutoMLJobOutputsUnionAsMLTableJobOutput(
      MLTableJobOutput.fromMap(map),
    ),
    'triton_model' => AutoMLJobOutputsUnionAsTritonModelJobOutput(
      TritonModelJobOutput.fromMap(map),
    ),
    'uri_file' => AutoMLJobOutputsUnionAsUriFileJobOutput(
      UriFileJobOutput.fromMap(map),
    ),
    'uri_folder' => AutoMLJobOutputsUnionAsUriFolderJobOutput(
      UriFolderJobOutput.fromMap(map),
    ),
    _ => throw FormatException('Unknown AutoMLJobOutputsUnion discriminator'),
  };
}

final class const AutoMLJobOutputsUnionAsCustomModelJobOutput(
  final CustomModelJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobOutputsUnionAsMLFlowModelJobOutput(
  final MLFlowModelJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobOutputsUnionAsMLTableJobOutput(
  final MLTableJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const AutoMLJobOutputsUnionAsTritonModelJobOutput(
  final TritonModelJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const AutoMLJobOutputsUnionAsUriFileJobOutput(
  final UriFileJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const AutoMLJobOutputsUnionAsUriFolderJobOutput(
  final UriFolderJobOutput value,
) extends AutoMLJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'taskType' wire property.
sealed class AutoMLJobTaskDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutoMLJobTaskDetailsUnion item => item,
    Classification item => AutoMLJobTaskDetailsUnionAsClassification(item),
    Forecasting item => AutoMLJobTaskDetailsUnionAsForecasting(item),
    ImageClassification item => AutoMLJobTaskDetailsUnionAsImageClassification(
      item,
    ),
    ImageClassificationMultilabel item =>
      AutoMLJobTaskDetailsUnionAsImageClassificationMultilabel(item),
    ImageInstanceSegmentation item =>
      AutoMLJobTaskDetailsUnionAsImageInstanceSegmentation(item),
    ImageObjectDetection item =>
      AutoMLJobTaskDetailsUnionAsImageObjectDetection(item),
    Regression item => AutoMLJobTaskDetailsUnionAsRegression(item),
    TextClassification item => AutoMLJobTaskDetailsUnionAsTextClassification(
      item,
    ),
    TextClassificationMultilabel item =>
      AutoMLJobTaskDetailsUnionAsTextClassificationMultilabel(item),
    TextNer item => AutoMLJobTaskDetailsUnionAsTextNer(item),
    Map map => pulumi.decodeObject(map, AutoMLJobTaskDetailsUnion.fromMap),
    _ => throw FormatException('Invalid AutoMLJobTaskDetailsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Classification' => AutoMLJobTaskDetailsUnionAsClassification(
      Classification.fromMap(map),
    ),
    'Forecasting' => AutoMLJobTaskDetailsUnionAsForecasting(
      Forecasting.fromMap(map),
    ),
    'ImageClassification' => AutoMLJobTaskDetailsUnionAsImageClassification(
      ImageClassification.fromMap(map),
    ),
    'ImageClassificationMultilabel' =>
      AutoMLJobTaskDetailsUnionAsImageClassificationMultilabel(
        ImageClassificationMultilabel.fromMap(map),
      ),
    'ImageInstanceSegmentation' =>
      AutoMLJobTaskDetailsUnionAsImageInstanceSegmentation(
        ImageInstanceSegmentation.fromMap(map),
      ),
    'ImageObjectDetection' => AutoMLJobTaskDetailsUnionAsImageObjectDetection(
      ImageObjectDetection.fromMap(map),
    ),
    'Regression' => AutoMLJobTaskDetailsUnionAsRegression(
      Regression.fromMap(map),
    ),
    'TextClassification' => AutoMLJobTaskDetailsUnionAsTextClassification(
      TextClassification.fromMap(map),
    ),
    'TextClassificationMultilabel' =>
      AutoMLJobTaskDetailsUnionAsTextClassificationMultilabel(
        TextClassificationMultilabel.fromMap(map),
      ),
    'TextNER' => AutoMLJobTaskDetailsUnionAsTextNer(TextNer.fromMap(map)),
    _ => throw FormatException(
      'Unknown AutoMLJobTaskDetailsUnion discriminator',
    ),
  };
}

final class const AutoMLJobTaskDetailsUnionAsClassification(
  final Classification value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Classification',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsForecasting(
  final Forecasting value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'Forecasting', ...value.toMap()};
}

final class const AutoMLJobTaskDetailsUnionAsImageClassification(
  final ImageClassification value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageClassification',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsImageClassificationMultilabel(
  final ImageClassificationMultilabel value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageClassificationMultilabel',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsImageInstanceSegmentation(
  final ImageInstanceSegmentation value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageInstanceSegmentation',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsImageObjectDetection(
  final ImageObjectDetection value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ImageObjectDetection',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsRegression(final Regression value)
    extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'Regression', ...value.toMap()};
}

final class const AutoMLJobTaskDetailsUnionAsTextClassification(
  final TextClassification value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'TextClassification',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsTextClassificationMultilabel(
  final TextClassificationMultilabel value,
) extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'TextClassificationMultilabel',
    ...value.toMap(),
  };
}

final class const AutoMLJobTaskDetailsUnionAsTextNer(final TextNer value)
    extends AutoMLJobTaskDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'taskType': 'TextNER', ...value.toMap()};
}
