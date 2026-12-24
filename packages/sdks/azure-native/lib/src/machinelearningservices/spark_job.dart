import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'job_service.dart';
import 'managed_identity.dart';
import 'notification_setting.dart';
import 'queue_settings.dart';
import 'spark_job_python_entry.dart';
import 'spark_job_scala_entry.dart';
import 'spark_resource_configuration.dart';
import 'user_identity.dart';

/// Spark job definition.
class SparkJob {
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
  final pulumi.Input<NotificationSetting?>? notificationSetting;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Python files used in the job.
  final pulumi.Input<List<String>?>? pyFiles;

  /// Queue settings for the job
  final pulumi.Input<QueueSettings?>? queueSettings;

  /// Compute Resource configuration for the job.
  final pulumi.Input<SparkResourceConfiguration?>? resources;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobService>?>? services;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [SparkJob].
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
    this.tags,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [entry].
  pulumi.Output<SparkJobEntryUnion> get entryValue =>
      pulumi.decodeUnionInput<SparkJobEntryUnion>(
        entry,
        SparkJobEntryUnion.fromValue,
      );

  /// Typed view of [identity].
  pulumi.Output<SparkJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<SparkJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : SparkJobIdentityUnion.fromValue(value),
        ),
      };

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
            NotificationSetting,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'outputs': ?outputs,
      'properties': ?properties,
      'pyFiles': ?pyFiles,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettings,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            SparkResourceConfiguration,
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
      pyFiles: pulumi.decodeOptionalInput(
        map['pyFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queueSettings: pulumi.decodeOptionalObjectInput(
        map['queueSettings'],
        QueueSettings.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        SparkResourceConfiguration.fromMap,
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

/// Typed variants selected by the 'sparkJobEntryType' wire property.
sealed class SparkJobEntryUnion implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobEntryUnion item => item,
    SparkJobPythonEntry item => SparkJobEntryUnionAsSparkJobPythonEntry(item),
    SparkJobScalaEntry item => SparkJobEntryUnionAsSparkJobScalaEntry(item),
    Map map => pulumi.decodeObject(map, SparkJobEntryUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobEntryUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['sparkJobEntryType']) {
        'SparkJobPythonEntry' => SparkJobEntryUnionAsSparkJobPythonEntry(
          SparkJobPythonEntry.fromMap(map),
        ),
        'SparkJobScalaEntry' => SparkJobEntryUnionAsSparkJobScalaEntry(
          SparkJobScalaEntry.fromMap(map),
        ),
        _ => throw FormatException('Unknown SparkJobEntryUnion discriminator'),
      };
}

final class const SparkJobEntryUnionAsSparkJobPythonEntry(
  final SparkJobPythonEntry value,
) extends SparkJobEntryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sparkJobEntryType': 'SparkJobPythonEntry',
    ...value.toMap(),
  };
}

final class const SparkJobEntryUnionAsSparkJobScalaEntry(
  final SparkJobScalaEntry value,
) extends SparkJobEntryUnion {
  @override
  Map<String, dynamic> toMap() => {
    'sparkJobEntryType': 'SparkJobScalaEntry',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class SparkJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SparkJobIdentityUnion item => item,
    AmlToken item => SparkJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => SparkJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => SparkJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, SparkJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid SparkJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => SparkJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => SparkJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => SparkJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException('Unknown SparkJobIdentityUnion discriminator'),
  };
}

final class const SparkJobIdentityUnionAsAmlToken(final AmlToken value)
    extends SparkJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const SparkJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends SparkJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const SparkJobIdentityUnionAsUserIdentity(final UserIdentity value)
    extends SparkJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}
