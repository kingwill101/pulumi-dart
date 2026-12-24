import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'job_service.dart';
import 'label_category.dart';
import 'labeling_data_configuration.dart';
import 'labeling_job_image_properties.dart';
import 'labeling_job_instructions.dart';
import 'labeling_job_text_properties.dart';
import 'managed_identity.dart';
import 'mlassist_configuration_disabled.dart';
import 'mlassist_configuration_enabled.dart';
import 'notification_setting.dart';
import 'secret_configuration.dart';
import 'user_identity.dart';

/// Labeling job definition
class LabelingJob {
  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// Configuration of data used in the job.
  final pulumi.Input<LabelingDataConfiguration?>? dataConfiguration;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  final pulumi.Input<String?>? experimentName;

  /// Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// Defaults to AmlToken if null.
  final pulumi.Input<dynamic>? identity;

  /// Is the asset archived?
  final pulumi.Input<bool?>? isArchived;

  /// Labeling instructions of the job.
  final pulumi.Input<LabelingJobInstructions?>? jobInstructions;

  /// Enum to determine the type of job.
  /// Expected value is 'Labeling'.
  final pulumi.Input<String> jobType;

  /// Label categories of the job.
  final pulumi.Input<Map<String, LabelCategory>?>? labelCategories;

  /// Media type specific properties in the job.
  final pulumi.Input<dynamic>? labelingJobMediaProperties;

  /// Configuration of MLAssist feature in the job.
  final pulumi.Input<dynamic>? mlAssistConfiguration;

  /// Notification setting for the job
  final pulumi.Input<NotificationSetting?>? notificationSetting;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Configuration for secrets to be made available during runtime.
  final pulumi.Input<Map<String, SecretConfiguration>?>? secretsConfiguration;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobService>?>? services;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [LabelingJob].
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [dataConfiguration] Configuration of data used in the job.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [isArchived] Is the asset archived?
  /// [jobInstructions] Labeling instructions of the job.
  /// [jobType] Enum to determine the type of job.
  /// [labelCategories] Label categories of the job.
  /// [labelingJobMediaProperties] Media type specific properties in the job.
  /// [mlAssistConfiguration] Configuration of MLAssist feature in the job.
  /// [notificationSetting] Notification setting for the job
  /// [properties] The asset property dictionary.
  /// [secretsConfiguration] Configuration for secrets to be made available during runtime.
  /// [services] List of JobEndpoints.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.componentId,
    this.computeId,
    this.dataConfiguration,
    this.description,
    this.displayName,
    pulumi.Input<String?>? experimentName,
    this.identity,
    pulumi.Input<bool?>? isArchived,
    this.jobInstructions,
    required this.jobType,
    this.labelCategories,
    this.labelingJobMediaProperties,
    this.mlAssistConfiguration,
    this.notificationSetting,
    this.properties,
    this.secretsConfiguration,
    this.services,
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [identity].
  pulumi.Output<LabelingJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<LabelingJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : LabelingJobIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [labelingJobMediaProperties].
  pulumi.Output<LabelingJobLabelingJobMediaPropertiesUnion?>?
  get labelingJobMediaPropertiesValue => switch (labelingJobMediaProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<LabelingJobLabelingJobMediaPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : LabelingJobLabelingJobMediaPropertiesUnion.fromValue(value),
      ),
  };

  /// Typed view of [mlAssistConfiguration].
  pulumi.Output<LabelingJobMlAssistConfigurationUnion?>?
  get mlAssistConfigurationValue => switch (mlAssistConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<LabelingJobMlAssistConfigurationUnion?>(
        input,
        (value) => value == null
            ? null
            : LabelingJobMlAssistConfigurationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'computeId': ?computeId,
      'dataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingDataConfiguration,
            Map<String, dynamic>
          >(dataConfiguration, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'experimentName': ?experimentName,
      'identity': ?identity,
      'isArchived': ?isArchived,
      'jobInstructions':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobInstructions,
            Map<String, dynamic>
          >(jobInstructions, (value) => value.toMap()),
      'jobType': jobType,
      'labelCategories':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, LabelCategory>,
            Map<String, Map<String, dynamic>>
          >(
            labelCategories,
            (value) =>
                pulumi.Input.encodeMapValues<
                  LabelCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labelingJobMediaProperties': ?labelingJobMediaProperties,
      'mlAssistConfiguration': ?mlAssistConfiguration,
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSetting,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'properties': ?properties,
      'secretsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, SecretConfiguration>,
            Map<String, Map<String, dynamic>>
          >(
            secretsConfiguration,
            (value) =>
                pulumi.Input.encodeMapValues<
                  SecretConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      componentId: pulumi.decodeOptionalInput(
        map['componentId'],
        pulumi.decodeString,
      ),
      computeId: pulumi.decodeOptionalInput(
        map['computeId'],
        pulumi.decodeString,
      ),
      dataConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataConfiguration'],
        LabelingDataConfiguration.fromMap,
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
      isArchived: pulumi.decodeOptionalInput(
        map['isArchived'],
        pulumi.decodeBool,
      ),
      jobInstructions: pulumi.decodeOptionalObjectInput(
        map['jobInstructions'],
        LabelingJobInstructions.fromMap,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      labelCategories: pulumi.decodeOptionalInput(
        map['labelCategories'],
        (value) => pulumi.decodeObjectMap(value, LabelCategory.fromMap),
      ),
      labelingJobMediaProperties: pulumi.decodeOptionalInput(
        map['labelingJobMediaProperties'],
        (value) => value,
      ),
      mlAssistConfiguration: pulumi.decodeOptionalInput(
        map['mlAssistConfiguration'],
        (value) => value,
      ),
      notificationSetting: pulumi.decodeOptionalObjectInput(
        map['notificationSetting'],
        NotificationSetting.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretsConfiguration: pulumi.decodeOptionalInput(
        map['secretsConfiguration'],
        (value) => pulumi.decodeObjectMap(value, SecretConfiguration.fromMap),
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

/// Typed variants selected by the 'identityType' wire property.
sealed class LabelingJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LabelingJobIdentityUnion item => item,
    AmlToken item => LabelingJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => LabelingJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => LabelingJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, LabelingJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid LabelingJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => LabelingJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => LabelingJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => LabelingJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown LabelingJobIdentityUnion discriminator',
    ),
  };
}

final class const LabelingJobIdentityUnionAsAmlToken(final AmlToken value)
    extends LabelingJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const LabelingJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends LabelingJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const LabelingJobIdentityUnionAsUserIdentity(
  final UserIdentity value,
) extends LabelingJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'mediaType' wire property.
sealed class LabelingJobLabelingJobMediaPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LabelingJobLabelingJobMediaPropertiesUnion item => item,
    LabelingJobImageProperties item =>
      LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobImageProperties(
        item,
      ),
    LabelingJobTextProperties item =>
      LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobTextProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      LabelingJobLabelingJobMediaPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid LabelingJobLabelingJobMediaPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mediaType']) {
    'Image' =>
      LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobImageProperties(
        LabelingJobImageProperties.fromMap(map),
      ),
    'Text' =>
      LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobTextProperties(
        LabelingJobTextProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown LabelingJobLabelingJobMediaPropertiesUnion discriminator',
    ),
  };
}

final class const LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobImageProperties(
  final LabelingJobImageProperties value,
) extends LabelingJobLabelingJobMediaPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'mediaType': 'Image', ...value.toMap()};
}

final class const LabelingJobLabelingJobMediaPropertiesUnionAsLabelingJobTextProperties(
  final LabelingJobTextProperties value,
) extends LabelingJobLabelingJobMediaPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'mediaType': 'Text', ...value.toMap()};
}

/// Typed variants selected by the 'mlAssist' wire property.
sealed class LabelingJobMlAssistConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LabelingJobMlAssistConfigurationUnion item => item,
    MLAssistConfigurationDisabled item =>
      LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationDisabled(
        item,
      ),
    MLAssistConfigurationEnabled item =>
      LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationEnabled(item),
    Map map => pulumi.decodeObject(
      map,
      LabelingJobMlAssistConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid LabelingJobMlAssistConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mlAssist']) {
    'Disabled' =>
      LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationDisabled(
        MLAssistConfigurationDisabled.fromMap(map),
      ),
    'Enabled' =>
      LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationEnabled(
        MLAssistConfigurationEnabled.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown LabelingJobMlAssistConfigurationUnion discriminator',
    ),
  };
}

final class const LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationDisabled(
  final MLAssistConfigurationDisabled value,
) extends LabelingJobMlAssistConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {'mlAssist': 'Disabled', ...value.toMap()};
}

final class const LabelingJobMlAssistConfigurationUnionAsMLAssistConfigurationEnabled(
  final MLAssistConfigurationEnabled value,
) extends LabelingJobMlAssistConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {'mlAssist': 'Enabled', ...value.toMap()};
}
