import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_token_response.dart';
import 'bandit_policy_response.dart';
import 'bayesian_sampling_algorithm_response.dart';
import 'custom_model_job_input_response.dart';
import 'custom_model_job_output_response.dart';
import 'grid_sampling_algorithm_response.dart';
import 'job_service_response.dart';
import 'literal_job_input_response.dart';
import 'managed_identity_response.dart';
import 'median_stopping_policy_response.dart';
import 'mlflow_model_job_input_response.dart';
import 'mlflow_model_job_output_response.dart';
import 'mltable_job_input_response.dart';
import 'mltable_job_output_response.dart';
import 'notification_setting_response.dart';
import 'objective_response.dart';
import 'queue_settings_response.dart';
import 'random_sampling_algorithm_response.dart';
import 'sweep_job_limits_response.dart';
import 'trial_component_response.dart';
import 'triton_model_job_input_response.dart';
import 'triton_model_job_output_response.dart';
import 'truncation_selection_policy_response.dart';
import 'uri_file_job_input_response.dart';
import 'uri_file_job_output_response.dart';
import 'uri_folder_job_input_response.dart';
import 'uri_folder_job_output_response.dart';
import 'user_identity_response.dart';

/// Sweep job definition.
class SweepJobResponse {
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
  final pulumi.Input<SweepJobLimitsResponse?>? limits;

  /// Notification setting for the job
  final pulumi.Input<NotificationSettingResponse?>? notificationSetting;

  /// [Required] Optimization objective.
  final pulumi.Input<ObjectiveResponse> objective;

  /// Mapping of output data bindings used in the job.
  final pulumi.Input<Map<String, dynamic>?>? outputs;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Queue settings for the job
  final pulumi.Input<QueueSettingsResponse?>? queueSettings;

  /// [Required] The hyperparameter sampling algorithm
  final pulumi.Input<dynamic> samplingAlgorithm;

  /// [Required] A dictionary containing each parameter and its distribution. The dictionary key is the name of the parameter
  final pulumi.Input<dynamic> searchSpace;

  /// List of JobEndpoints.
  /// For local jobs, a job endpoint will have an endpoint value of FileStreamObject.
  final pulumi.Input<Map<String, JobServiceResponse>?>? services;

  /// Status of the job.
  final pulumi.Input<String> status;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// [Required] Trial component definition.
  final pulumi.Input<TrialComponentResponse> trial;

  /// Creates a new [SweepJobResponse].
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
  /// [status] Status of the job.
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
    required this.status,
    this.tags,
    required this.trial,
  }) : experimentName = experimentName ?? pulumi.Input.fromValue('Default'),
       isArchived = isArchived ?? pulumi.Input.fromValue(false);

  /// Typed view of [earlyTermination].
  pulumi.Output<SweepJobResponseEarlyTerminationUnion?>?
  get earlyTerminationValue => switch (earlyTermination) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SweepJobResponseEarlyTerminationUnion?>(
        input,
        (value) => value == null
            ? null
            : SweepJobResponseEarlyTerminationUnion.fromValue(value),
      ),
  };

  /// Typed view of [identity].
  pulumi.Output<SweepJobResponseIdentityUnion?>? get identityValue =>
      switch (identity) {
        null => null,
        final input => pulumi.decodeUnionInput<SweepJobResponseIdentityUnion?>(
          input,
          (value) => value == null
              ? null
              : SweepJobResponseIdentityUnion.fromValue(value),
        ),
      };

  /// Typed view of [inputs].
  pulumi.Output<Map<String, SweepJobResponseInputsUnion>?>? get inputsValue =>
      inputs?.toOutput().apply<Map<String, SweepJobResponseInputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, SweepJobResponseInputsUnion>>(
              value,
              (items) => pulumi.decodeMap<SweepJobResponseInputsUnion>(
                items,
                SweepJobResponseInputsUnion.fromValue,
              ),
            ),
      );

  /// Typed view of [outputs].
  pulumi.Output<Map<String, SweepJobResponseOutputsUnion>?>? get outputsValue =>
      outputs?.toOutput().apply<Map<String, SweepJobResponseOutputsUnion>?>(
        (value) =>
            pulumi.decodeOptional<Map<String, SweepJobResponseOutputsUnion>>(
              value,
              (items) => pulumi.decodeMap<SweepJobResponseOutputsUnion>(
                items,
                SweepJobResponseOutputsUnion.fromValue,
              ),
            ),
      );

  /// Typed view of [samplingAlgorithm].
  pulumi.Output<SweepJobResponseSamplingAlgorithmUnion>
  get samplingAlgorithmValue =>
      pulumi.decodeUnionInput<SweepJobResponseSamplingAlgorithmUnion>(
        samplingAlgorithm,
        SweepJobResponseSamplingAlgorithmUnion.fromValue,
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
            SweepJobLimitsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'notificationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notificationSetting, (value) => value.toMap()),
      'objective':
          pulumi.Input.mapInputValue<ObjectiveResponse, Map<String, dynamic>>(
            objective,
            (value) => value.toMap(),
          ),
      'outputs': ?outputs,
      'properties': ?properties,
      'queueSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueSettingsResponse,
            Map<String, dynamic>
          >(queueSettings, (value) => value.toMap()),
      'samplingAlgorithm': samplingAlgorithm,
      'searchSpace': searchSpace,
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
      'trial':
          pulumi.Input.mapInputValue<
            TrialComponentResponse,
            Map<String, dynamic>
          >(trial, (value) => value.toMap()),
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
        SweepJobLimitsResponse.fromMap,
      ),
      notificationSetting: pulumi.decodeOptionalObjectInput(
        map['notificationSetting'],
        NotificationSettingResponse.fromMap,
      ),
      objective: pulumi.decodeObjectInput(
        map['objective'],
        ObjectiveResponse.fromMap,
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
      samplingAlgorithm: pulumi.decodeInput(
        map['samplingAlgorithm'],
        (value) => value,
      ),
      searchSpace: pulumi.decodeInput(map['searchSpace'], (value) => value),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(value, JobServiceResponse.fromMap),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trial: pulumi.decodeObjectInput(
        map['trial'],
        TrialComponentResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'policyType' wire property.
sealed class SweepJobResponseEarlyTerminationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobResponseEarlyTerminationUnion item => item,
    BanditPolicyResponse item =>
      SweepJobResponseEarlyTerminationUnionAsBanditPolicyResponse(item),
    MedianStoppingPolicyResponse item =>
      SweepJobResponseEarlyTerminationUnionAsMedianStoppingPolicyResponse(item),
    TruncationSelectionPolicyResponse item =>
      SweepJobResponseEarlyTerminationUnionAsTruncationSelectionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SweepJobResponseEarlyTerminationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SweepJobResponseEarlyTerminationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['policyType']) {
    'Bandit' => SweepJobResponseEarlyTerminationUnionAsBanditPolicyResponse(
      BanditPolicyResponse.fromMap(map),
    ),
    'MedianStopping' =>
      SweepJobResponseEarlyTerminationUnionAsMedianStoppingPolicyResponse(
        MedianStoppingPolicyResponse.fromMap(map),
      ),
    'TruncationSelection' =>
      SweepJobResponseEarlyTerminationUnionAsTruncationSelectionPolicyResponse(
        TruncationSelectionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SweepJobResponseEarlyTerminationUnion discriminator',
    ),
  };
}

final class const SweepJobResponseEarlyTerminationUnionAsBanditPolicyResponse(
  final BanditPolicyResponse value,
) extends SweepJobResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {'policyType': 'Bandit', ...value.toMap()};
}

final class const SweepJobResponseEarlyTerminationUnionAsMedianStoppingPolicyResponse(
  final MedianStoppingPolicyResponse value,
) extends SweepJobResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'MedianStopping',
    ...value.toMap(),
  };
}

final class const SweepJobResponseEarlyTerminationUnionAsTruncationSelectionPolicyResponse(
  final TruncationSelectionPolicyResponse value,
) extends SweepJobResponseEarlyTerminationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'policyType': 'TruncationSelection',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'identityType' wire property.
sealed class SweepJobResponseIdentityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobResponseIdentityUnion item => item,
    AmlTokenResponse item => SweepJobResponseIdentityUnionAsAmlTokenResponse(
      item,
    ),
    ManagedIdentityResponse item =>
      SweepJobResponseIdentityUnionAsManagedIdentityResponse(item),
    UserIdentityResponse item =>
      SweepJobResponseIdentityUnionAsUserIdentityResponse(item),
    Map map => pulumi.decodeObject(map, SweepJobResponseIdentityUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobResponseIdentityUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['identityType']) {
    'AMLToken' => SweepJobResponseIdentityUnionAsAmlTokenResponse(
      AmlTokenResponse.fromMap(map),
    ),
    'Managed' => SweepJobResponseIdentityUnionAsManagedIdentityResponse(
      ManagedIdentityResponse.fromMap(map),
    ),
    'UserIdentity' => SweepJobResponseIdentityUnionAsUserIdentityResponse(
      UserIdentityResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SweepJobResponseIdentityUnion discriminator',
    ),
  };
}

final class const SweepJobResponseIdentityUnionAsAmlTokenResponse(
  final AmlTokenResponse value,
) extends SweepJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'AMLToken',
    ...value.toMap(),
  };
}

final class const SweepJobResponseIdentityUnionAsManagedIdentityResponse(
  final ManagedIdentityResponse value,
) extends SweepJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {'identityType': 'Managed', ...value.toMap()};
}

final class const SweepJobResponseIdentityUnionAsUserIdentityResponse(
  final UserIdentityResponse value,
) extends SweepJobResponseIdentityUnion {
  @override
  Map<String, dynamic> toMap() => {
    'identityType': 'UserIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobInputType' wire property.
sealed class SweepJobResponseInputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobResponseInputsUnion item => item,
    CustomModelJobInputResponse item =>
      SweepJobResponseInputsUnionAsCustomModelJobInputResponse(item),
    LiteralJobInputResponse item =>
      SweepJobResponseInputsUnionAsLiteralJobInputResponse(item),
    MLFlowModelJobInputResponse item =>
      SweepJobResponseInputsUnionAsMLFlowModelJobInputResponse(item),
    MLTableJobInputResponse item =>
      SweepJobResponseInputsUnionAsMLTableJobInputResponse(item),
    TritonModelJobInputResponse item =>
      SweepJobResponseInputsUnionAsTritonModelJobInputResponse(item),
    UriFileJobInputResponse item =>
      SweepJobResponseInputsUnionAsUriFileJobInputResponse(item),
    UriFolderJobInputResponse item =>
      SweepJobResponseInputsUnionAsUriFolderJobInputResponse(item),
    Map map => pulumi.decodeObject(map, SweepJobResponseInputsUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobResponseInputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobInputType']) {
    'custom_model' => SweepJobResponseInputsUnionAsCustomModelJobInputResponse(
      CustomModelJobInputResponse.fromMap(map),
    ),
    'literal' => SweepJobResponseInputsUnionAsLiteralJobInputResponse(
      LiteralJobInputResponse.fromMap(map),
    ),
    'mlflow_model' => SweepJobResponseInputsUnionAsMLFlowModelJobInputResponse(
      MLFlowModelJobInputResponse.fromMap(map),
    ),
    'mltable' => SweepJobResponseInputsUnionAsMLTableJobInputResponse(
      MLTableJobInputResponse.fromMap(map),
    ),
    'triton_model' => SweepJobResponseInputsUnionAsTritonModelJobInputResponse(
      TritonModelJobInputResponse.fromMap(map),
    ),
    'uri_file' => SweepJobResponseInputsUnionAsUriFileJobInputResponse(
      UriFileJobInputResponse.fromMap(map),
    ),
    'uri_folder' => SweepJobResponseInputsUnionAsUriFolderJobInputResponse(
      UriFolderJobInputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SweepJobResponseInputsUnion discriminator',
    ),
  };
}

final class const SweepJobResponseInputsUnionAsCustomModelJobInputResponse(
  final CustomModelJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseInputsUnionAsLiteralJobInputResponse(
  final LiteralJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'literal', ...value.toMap()};
}

final class const SweepJobResponseInputsUnionAsMLFlowModelJobInputResponse(
  final MLFlowModelJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseInputsUnionAsMLTableJobInputResponse(
  final MLTableJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {'jobInputType': 'mltable', ...value.toMap()};
}

final class const SweepJobResponseInputsUnionAsTritonModelJobInputResponse(
  final TritonModelJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseInputsUnionAsUriFileJobInputResponse(
  final UriFileJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SweepJobResponseInputsUnionAsUriFolderJobInputResponse(
  final UriFolderJobInputResponse value,
) extends SweepJobResponseInputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobInputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'jobOutputType' wire property.
sealed class SweepJobResponseOutputsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobResponseOutputsUnion item => item,
    CustomModelJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsCustomModelJobOutputResponse(item),
    MLFlowModelJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(item),
    MLTableJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsMLTableJobOutputResponse(item),
    TritonModelJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsTritonModelJobOutputResponse(item),
    UriFileJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsUriFileJobOutputResponse(item),
    UriFolderJobOutputResponse item =>
      SweepJobResponseOutputsUnionAsUriFolderJobOutputResponse(item),
    Map map => pulumi.decodeObject(map, SweepJobResponseOutputsUnion.fromMap),
    _ => throw FormatException('Invalid SweepJobResponseOutputsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobOutputType']) {
    'custom_model' =>
      SweepJobResponseOutputsUnionAsCustomModelJobOutputResponse(
        CustomModelJobOutputResponse.fromMap(map),
      ),
    'mlflow_model' =>
      SweepJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
        MLFlowModelJobOutputResponse.fromMap(map),
      ),
    'mltable' => SweepJobResponseOutputsUnionAsMLTableJobOutputResponse(
      MLTableJobOutputResponse.fromMap(map),
    ),
    'triton_model' =>
      SweepJobResponseOutputsUnionAsTritonModelJobOutputResponse(
        TritonModelJobOutputResponse.fromMap(map),
      ),
    'uri_file' => SweepJobResponseOutputsUnionAsUriFileJobOutputResponse(
      UriFileJobOutputResponse.fromMap(map),
    ),
    'uri_folder' => SweepJobResponseOutputsUnionAsUriFolderJobOutputResponse(
      UriFolderJobOutputResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SweepJobResponseOutputsUnion discriminator',
    ),
  };
}

final class const SweepJobResponseOutputsUnionAsCustomModelJobOutputResponse(
  final CustomModelJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'custom_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseOutputsUnionAsMLFlowModelJobOutputResponse(
  final MLFlowModelJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mlflow_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseOutputsUnionAsMLTableJobOutputResponse(
  final MLTableJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'mltable',
    ...value.toMap(),
  };
}

final class const SweepJobResponseOutputsUnionAsTritonModelJobOutputResponse(
  final TritonModelJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'triton_model',
    ...value.toMap(),
  };
}

final class const SweepJobResponseOutputsUnionAsUriFileJobOutputResponse(
  final UriFileJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_file',
    ...value.toMap(),
  };
}

final class const SweepJobResponseOutputsUnionAsUriFolderJobOutputResponse(
  final UriFolderJobOutputResponse value,
) extends SweepJobResponseOutputsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobOutputType': 'uri_folder',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'samplingAlgorithmType' wire property.
sealed class SweepJobResponseSamplingAlgorithmUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SweepJobResponseSamplingAlgorithmUnion item => item,
    BayesianSamplingAlgorithmResponse item =>
      SweepJobResponseSamplingAlgorithmUnionAsBayesianSamplingAlgorithmResponse(
        item,
      ),
    GridSamplingAlgorithmResponse item =>
      SweepJobResponseSamplingAlgorithmUnionAsGridSamplingAlgorithmResponse(
        item,
      ),
    RandomSamplingAlgorithmResponse item =>
      SweepJobResponseSamplingAlgorithmUnionAsRandomSamplingAlgorithmResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SweepJobResponseSamplingAlgorithmUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SweepJobResponseSamplingAlgorithmUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['samplingAlgorithmType']) {
    'Bayesian' =>
      SweepJobResponseSamplingAlgorithmUnionAsBayesianSamplingAlgorithmResponse(
        BayesianSamplingAlgorithmResponse.fromMap(map),
      ),
    'Grid' =>
      SweepJobResponseSamplingAlgorithmUnionAsGridSamplingAlgorithmResponse(
        GridSamplingAlgorithmResponse.fromMap(map),
      ),
    'Random' =>
      SweepJobResponseSamplingAlgorithmUnionAsRandomSamplingAlgorithmResponse(
        RandomSamplingAlgorithmResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SweepJobResponseSamplingAlgorithmUnion discriminator',
    ),
  };
}

final class const SweepJobResponseSamplingAlgorithmUnionAsBayesianSamplingAlgorithmResponse(
  final BayesianSamplingAlgorithmResponse value,
) extends SweepJobResponseSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Bayesian',
    ...value.toMap(),
  };
}

final class const SweepJobResponseSamplingAlgorithmUnionAsGridSamplingAlgorithmResponse(
  final GridSamplingAlgorithmResponse value,
) extends SweepJobResponseSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Grid',
    ...value.toMap(),
  };
}

final class const SweepJobResponseSamplingAlgorithmUnionAsRandomSamplingAlgorithmResponse(
  final RandomSamplingAlgorithmResponse value,
) extends SweepJobResponseSamplingAlgorithmUnion {
  @override
  Map<String, dynamic> toMap() => {
    'samplingAlgorithmType': 'Random',
    ...value.toMap(),
  };
}
