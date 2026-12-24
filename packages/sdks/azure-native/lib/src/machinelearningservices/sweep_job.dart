import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token.dart';
import 'bandit_policy.dart';
import 'bayesian_sampling_algorithm.dart';
import 'custom_model_job_input.dart';
import 'custom_model_job_output.dart';
import 'grid_sampling_algorithm.dart';
import 'job_service.dart';
import 'literal_job_input.dart';
import 'managed_identity.dart';
import 'median_stopping_policy.dart';
import 'mlflow_model_job_input.dart';
import 'mlflow_model_job_output.dart';
import 'mltable_job_input.dart';
import 'mltable_job_output.dart';
import 'notification_setting.dart';
import 'objective.dart';
import 'queue_settings.dart';
import 'random_sampling_algorithm.dart';
import 'sweep_job_limits.dart';
import 'trial_component.dart';
import 'triton_model_job_input.dart';
import 'triton_model_job_output.dart';
import 'truncation_selection_policy.dart';
import 'uri_file_job_input.dart';
import 'uri_file_job_output.dart';
import 'uri_folder_job_input.dart';
import 'uri_folder_job_output.dart';
import 'user_identity.dart';

/// Sweep job definition.
class SweepJob {
  /// ARM resource ID of the component resource.
  final pulumi.Input<String?>? componentId;

  /// ARM resource ID of the compute resource.
  final pulumi.Input<String?>? computeId;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of job.
  final pulumi.Input<String?>? displayName;

  /// Early termination policies enable canceling poor-performing runs before they complete
  final pulumi.Input<dynamic>? earlyTermination;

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
  /// Expected value is 'Sweep'.
  final pulumi.Input<String> jobType;

  /// Sweep Job limit.
  final pulumi.Input<SweepJobLimits?>? limits;

  /// Notification setting for the job
  final pulumi.Input<NotificationSetting?>? notificationSetting;

  /// [Required] Optimization objective.
  final pulumi.Input<Objective> objective;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Queue settings for the job
  final pulumi.Input<QueueSettings?>? queueSettings;

  /// [Required] The hyperparameter sampling algorithm
  final pulumi.Input<dynamic> samplingAlgorithm;

  /// [Required] A dictionary containing each parameter and its distribution. The dictionary key is the name of the parameter
  final pulumi.Input<dynamic> searchSpace;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobService>?>? services;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// [Required] Trial component definition.
  final pulumi.Input<TrialComponent> trial;

  /// Creates a new [SweepJob].
  /// [componentId] ARM resource ID of the component resource.
  /// [computeId] ARM resource ID of the compute resource.
  /// [description] The asset description text.
  /// [displayName] Display name of job.
  /// [earlyTermination] Early termination policies enable canceling poor-performing runs before they complete
  /// [experimentName] The name of the experiment the job belongs to. If not set, the job is placed in the "Default" experiment.
  /// [identity] Identity configuration. If set, this should be one of AmlToken, ManagedIdentity, UserIdentity or null.
  /// [inputs] Mapping of input data bindings used in the job.
  /// [isArchived] Is the asset archived?
  /// [jobType] Enum to determine the type of job.
  /// [limits] Sweep Job limit.
  /// [notificationSetting] Notification setting for the job
  /// [objective] [Required] Optimization objective.
  /// [outputs] Mapping of output data bindings used in the job.
  /// [properties] The asset property dictionary.
  /// [queueSettings] Queue settings for the job
  /// [samplingAlgorithm] [Required] The hyperparameter sampling algorithm
  /// [searchSpace] [Required] A dictionary containing each parameter and its distribution. The dictionary key is the name of the parameter
  /// [services] List of JobEndpoints.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  /// [trial] [Required] Trial component definition.
  new({
    this.componentId,
    this.computeId,
    this.description,
    this.displayName,
    this.earlyTermination,
    pulumi.Input<String?>? experimentName,
    this.identity,
    this.inputs,
    pulumi.Input<bool?>? isArchived,
    required this.jobType,
    this.limits,
    this.notificationSetting,
    required this.objective,
    this.outputs,
    this.properties,
    this.queueSettings,
    required this.samplingAlgorithm,
    required this.searchSpace,
    this.services,
    this.tags,
    required this.trial,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [earlyTermination].
  pulumi.Output<SweepJobEarlyTerminationUnion?>? get earlyTerminationValue =>
      switch (earlyTermination) {
        null => null,
        final input => pulumi.decodeUnionInput<SweepJobEarlyTerminationUnion?>(
          input,
          (value) => value == null
              ? null
              : SweepJobEarlyTerminationUnion.fromValue(value),
        ),
      };

  /// Typed view of [identity].
  pulumi.Output<SweepJobIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<SweepJobIdentityUnion?>(
          input,
          (value) =>
              value == null ? null : SweepJobIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, SweepJobInputsUnion>?>? get inputsValue =>
      inputs?.toOutput().apply<Map<String, SweepJobInputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, SweepJobInputsUnion>>(
          value,
          (items) => pulumi.decodeMap<SweepJobInputsUnion>(
            items,
            SweepJobInputsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, SweepJobOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, SweepJobOutputsUnion>?>(
        (value) => pulumi.decodeOptional<Map<String, SweepJobOutputsUnion>>(
          value,
          (items) => pulumi.decodeMap<SweepJobOutputsUnion>(
            items,
            SweepJobOutputsUnion.fromValue,
          ),
        ),
      );

  /// Typed view of [samplingAlgorithm].
  pulumi.Output<SweepJobSamplingAlgorithmUnion> get samplingAlgorithmValue =>
      pulumi.decodeUnionInput<SweepJobSamplingAlgorithmUnion>(
        samplingAlgorithm,
        SweepJobSamplingAlgorithmUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': ?componentId,
      'computeId': ?computeId,
      'description': ?description,
      'displayName': ?displayName,
      'earlyTermination': ?earlyTermination,
      'experimentName': ?experimentName,
      'identity': ?identity,
      'inputs': ?inputs,
      'isArchived': ?isArchived,
      'jobType': jobType,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            SweepJobLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSetting,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'objective': pulumi.Input.mapInputValue<Objective, Map<String, dynamic>>(
        objective,
        (value) => value.toMap(),
      ),
      'outputs': ?outputs,
      'properties': ?properties,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettings,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'samplingAlgorithm': samplingAlgorithm,
      'searchSpace': searchSpace,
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
      'trial': pulumi.Input.mapInputValue<TrialComponent, Map<String, dynamic>>(
        trial,
        (value) => value.toMap(),
      ),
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
      earlyTermination: pulumi.decodeOptionalInput(
        map['earlyTermination'],
        (value) => value,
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
        SweepJobLimits.fromMap,
      ),
      notificationSetting: pulumi.decodeOptionalObjectInput(
        map['notificationSetting'],
        NotificationSetting.fromMap,
      ),
      objective: pulumi.decodeObjectInput(map['objective'], Objective.fromMap),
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
      samplingAlgorithm: pulumi.decodeInput(
        map['samplingAlgorithm'],
        (value) => value,
      ),
      searchSpace: pulumi.decodeInput(map['searchSpace'], (value) => value),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(value, JobService.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trial: pulumi.decodeObjectInput(map['trial'], TrialComponent.fromMap),
    );
  }
}

/// Typed variants selected by the 'policyType' wire property.
sealed class SweepJobEarlyTerminationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobEarlyTerminationUnion item => item,
    BanditPolicy item => SweepJobEarlyTerminationUnionAsBanditPolicy(item),
    MedianStoppingPolicy item =>
      SweepJobEarlyTerminationUnionAsMedianStoppingPolicy(item),
    TruncationSelectionPolicy item =>
      SweepJobEarlyTerminationUnionAsTruncationSelectionPolicy(item),
    Map map => pulumi.decodeObject(map, SweepJobEarlyTerminationUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobEarlyTerminationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['policyType']) {
    'Bandit' => SweepJobEarlyTerminationUnionAsBanditPolicy(
      BanditPolicy.fromMap(map),
    ),
    'MedianStopping' => SweepJobEarlyTerminationUnionAsMedianStoppingPolicy(
      MedianStoppingPolicy.fromMap(map),
    ),
    'TruncationSelection' =>
      SweepJobEarlyTerminationUnionAsTruncationSelectionPolicy(
        TruncationSelectionPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SweepJobEarlyTerminationUnion discriminator',
    ),
  };
}

final class const SweepJobEarlyTerminationUnionAsBanditPolicy(
  final BanditPolicy value,
) extends SweepJobEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {'policyType': 'Bandit', ...value.toMap()};
}

final class const SweepJobEarlyTerminationUnionAsMedianStoppingPolicy(
  final MedianStoppingPolicy value,
) extends SweepJobEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'MedianStopping',
    ...value.toMap(),
  };
}

final class const SweepJobEarlyTerminationUnionAsTruncationSelectionPolicy(
  final TruncationSelectionPolicy value,
) extends SweepJobEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'TruncationSelection',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class SweepJobIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobIdentityUnion item => item,
    AmlToken item => SweepJobIdentityUnionAsAmlToken(item),
    ManagedIdentity item => SweepJobIdentityUnionAsManagedIdentity(item),
    UserIdentity item => SweepJobIdentityUnionAsUserIdentity(item),
    Map map => pulumi.decodeObject(map, SweepJobIdentityUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => SweepJobIdentityUnionAsAmlToken(AmlToken.fromMap(map)),
    'Managed' => SweepJobIdentityUnionAsManagedIdentity(
      ManagedIdentity.fromMap(map),
    ),
    'UserIdentity' => SweepJobIdentityUnionAsUserIdentity(
      UserIdentity.fromMap(map),
    ),
    _ => throw FormatException('Unknown SweepJobIdentityUnion discriminator'),
  };
}

final class const SweepJobIdentityUnionAsAmlToken(final AmlToken value)
    extends SweepJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const SweepJobIdentityUnionAsManagedIdentity(
  final ManagedIdentity value,
) extends SweepJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const SweepJobIdentityUnionAsUserIdentity(final UserIdentity value)
    extends SweepJobIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class SweepJobInputsUnion implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobInputsUnion item => item,
    CustomModelJobInput item => SweepJobInputsUnionAsCustomModelJobInput(item),
    LiteralJobInput item => SweepJobInputsUnionAsLiteralJobInput(item),
    MLFlowModelJobInput item => SweepJobInputsUnionAsMLFlowModelJobInput(item),
    MLTableJobInput item => SweepJobInputsUnionAsMLTableJobInput(item),
    TritonModelJobInput item => SweepJobInputsUnionAsTritonModelJobInput(item),
    UriFileJobInput item => SweepJobInputsUnionAsUriFileJobInput(item),
    UriFolderJobInput item => SweepJobInputsUnionAsUriFolderJobInput(item),
    Map map => pulumi.decodeObject(map, SweepJobInputsUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => SweepJobInputsUnionAsCustomModelJobInput(
      CustomModelJobInput.fromMap(map),
    ),
    'literal' => SweepJobInputsUnionAsLiteralJobInput(
      LiteralJobInput.fromMap(map),
    ),
    'mlflow_model' => SweepJobInputsUnionAsMLFlowModelJobInput(
      MLFlowModelJobInput.fromMap(map),
    ),
    'mltable' => SweepJobInputsUnionAsMLTableJobInput(
      MLTableJobInput.fromMap(map),
    ),
    'triton_model' => SweepJobInputsUnionAsTritonModelJobInput(
      TritonModelJobInput.fromMap(map),
    ),
    'uri_file' => SweepJobInputsUnionAsUriFileJobInput(
      UriFileJobInput.fromMap(map),
    ),
    'uri_folder' => SweepJobInputsUnionAsUriFolderJobInput(
      UriFolderJobInput.fromMap(map),
    ),
    _ => throw FormatException('Unknown SweepJobInputsUnion discriminator'),
  };
}

final class const SweepJobInputsUnionAsCustomModelJobInput(
  final CustomModelJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SweepJobInputsUnionAsLiteralJobInput(
  final LiteralJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const SweepJobInputsUnionAsMLFlowModelJobInput(
  final MLFlowModelJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SweepJobInputsUnionAsMLTableJobInput(
  final MLTableJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const SweepJobInputsUnionAsTritonModelJobInput(
  final TritonModelJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SweepJobInputsUnionAsUriFileJobInput(
  final UriFileJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SweepJobInputsUnionAsUriFolderJobInput(
  final UriFolderJobInput value,
) extends SweepJobInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class SweepJobOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobOutputsUnion item => item,
    CustomModelJobOutput item => SweepJobOutputsUnionAsCustomModelJobOutput(
      item,
    ),
    MLFlowModelJobOutput item => SweepJobOutputsUnionAsMLFlowModelJobOutput(
      item,
    ),
    MLTableJobOutput item => SweepJobOutputsUnionAsMLTableJobOutput(item),
    TritonModelJobOutput item => SweepJobOutputsUnionAsTritonModelJobOutput(
      item,
    ),
    UriFileJobOutput item => SweepJobOutputsUnionAsUriFileJobOutput(item),
    UriFolderJobOutput item => SweepJobOutputsUnionAsUriFolderJobOutput(item),
    Map map => pulumi.decodeObject(map, SweepJobOutputsUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' => SweepJobOutputsUnionAsCustomModelJobOutput(
      CustomModelJobOutput.fromMap(map),
    ),
    'mlflow_model' => SweepJobOutputsUnionAsMLFlowModelJobOutput(
      MLFlowModelJobOutput.fromMap(map),
    ),
    'mltable' => SweepJobOutputsUnionAsMLTableJobOutput(
      MLTableJobOutput.fromMap(map),
    ),
    'triton_model' => SweepJobOutputsUnionAsTritonModelJobOutput(
      TritonModelJobOutput.fromMap(map),
    ),
    'uri_file' => SweepJobOutputsUnionAsUriFileJobOutput(
      UriFileJobOutput.fromMap(map),
    ),
    'uri_folder' => SweepJobOutputsUnionAsUriFolderJobOutput(
      UriFolderJobOutput.fromMap(map),
    ),
    _ => throw FormatException('Unknown SweepJobOutputsUnion discriminator'),
  };
}

final class const SweepJobOutputsUnionAsCustomModelJobOutput(
  final CustomModelJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SweepJobOutputsUnionAsMLFlowModelJobOutput(
  final MLFlowModelJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SweepJobOutputsUnionAsMLTableJobOutput(
  final MLTableJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const SweepJobOutputsUnionAsTritonModelJobOutput(
  final TritonModelJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SweepJobOutputsUnionAsUriFileJobOutput(
  final UriFileJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SweepJobOutputsUnionAsUriFolderJobOutput(
  final UriFolderJobOutput value,
) extends SweepJobOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'samplingAlgorithmType' wire property.
sealed class SweepJobSamplingAlgorithmUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobSamplingAlgorithmUnion item => item,
    BayesianSamplingAlgorithm item =>
      SweepJobSamplingAlgorithmUnionAsBayesianSamplingAlgorithm(item),
    GridSamplingAlgorithm item =>
      SweepJobSamplingAlgorithmUnionAsGridSamplingAlgorithm(item),
    RandomSamplingAlgorithm item =>
      SweepJobSamplingAlgorithmUnionAsRandomSamplingAlgorithm(item),
    Map map => pulumi.decodeObject(map, SweepJobSamplingAlgorithmUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobSamplingAlgorithmUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['samplingAlgorithmType']) {
        'Bayesian' => SweepJobSamplingAlgorithmUnionAsBayesianSamplingAlgorithm(
          BayesianSamplingAlgorithm.fromMap(map),
        ),
        'Grid' => SweepJobSamplingAlgorithmUnionAsGridSamplingAlgorithm(
          GridSamplingAlgorithm.fromMap(map),
        ),
        'Random' => SweepJobSamplingAlgorithmUnionAsRandomSamplingAlgorithm(
          RandomSamplingAlgorithm.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown SweepJobSamplingAlgorithmUnion discriminator',
        ),
      };
}

final class const SweepJobSamplingAlgorithmUnionAsBayesianSamplingAlgorithm(
  final BayesianSamplingAlgorithm value,
) extends SweepJobSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Bayesian',
    ...value.toMap(),
  };
}

final class const SweepJobSamplingAlgorithmUnionAsGridSamplingAlgorithm(
  final GridSamplingAlgorithm value,
) extends SweepJobSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Grid',
    ...value.toMap(),
  };
}

final class const SweepJobSamplingAlgorithmUnionAsRandomSamplingAlgorithm(
  final RandomSamplingAlgorithm value,
) extends SweepJobSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Random',
    ...value.toMap(),
  };
}
