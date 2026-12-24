import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_configuration_response.dart';
import 'container_resource_requirements_response.dart';
import 'data_collector_response.dart';
import 'default_scale_settings_response.dart';
import 'online_request_settings_response.dart';
import 'probe_settings_response.dart';
import 'target_utilization_scale_settings_response.dart';

/// Properties specific to a KubernetesOnlineDeployment.
class KubernetesOnlineDeploymentResponse {
  /// If true, enables Application Insights logging.
  final pulumi.Input<bool?>? appInsightsEnabled;

  /// Code configuration for the endpoint deployment.
  final pulumi.Input<CodeConfigurationResponse?>? codeConfiguration;

  /// The resource requirements for the container (cpu and memory).
  final pulumi.Input<ContainerResourceRequirementsResponse?>?
  containerResourceRequirements;

  /// The mdc configuration, we disable mdc when it's null.
  final pulumi.Input<DataCollectorResponse?>? dataCollector;

  /// Description of the endpoint deployment.
  final pulumi.Input<String?>? description;

  /// Enum to determine whether PublicNetworkAccess is Enabled or Disabled for egress of a deployment.
  final pulumi.Input<String?>? egressPublicNetworkAccess;

  /// Enum to determine endpoint compute type.
  /// Expected value is 'Kubernetes'.
  final pulumi.Input<String> endpointComputeType;

  /// ARM resource ID or AssetId of the environment specification for the endpoint deployment.
  final pulumi.Input<String?>? environmentId;

  /// Environment variables configuration for the deployment.
  final pulumi.Input<Map<String, String>?>? environmentVariables;

  /// Compute instance type. Default: Standard_F4s_v2.
  final pulumi.Input<String?>? instanceType;

  /// Liveness probe monitors the health of the container regularly.
  final pulumi.Input<ProbeSettingsResponse?>? livenessProbe;

  /// The URI path to the model.
  final pulumi.Input<String?>? model;

  /// The path to mount the model in custom container.
  final pulumi.Input<String?>? modelMountPath;

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Provisioning state for the endpoint deployment.
  final pulumi.Input<String> provisioningState;

  /// Readiness probe validates if the container is ready to serve traffic. The properties and defaults are the same as liveness probe.
  final pulumi.Input<ProbeSettingsResponse?>? readinessProbe;

  /// Request settings for the deployment.
  final pulumi.Input<OnlineRequestSettingsResponse?>? requestSettings;

  /// Scale settings for the deployment.
  /// If it is null or not provided,
  /// it defaults to TargetUtilizationScaleSettings for KubernetesOnlineDeployment
  /// and to DefaultScaleSettings for ManagedOnlineDeployment.
  final pulumi.Input<dynamic>? scaleSettings;

  /// Startup probe verify whether an application within a container has started successfully.
  final pulumi.Input<ProbeSettingsResponse?>? startupProbe;

  /// Creates a new [KubernetesOnlineDeploymentResponse].
  /// [appInsightsEnabled] If true, enables Application Insights logging.
  /// [codeConfiguration] Code configuration for the endpoint deployment.
  /// [containerResourceRequirements] The resource requirements for the container (cpu and memory).
  /// [dataCollector] The mdc configuration, we disable mdc when it's null.
  /// [description] Description of the endpoint deployment.
  /// [egressPublicNetworkAccess] Enum to determine whether PublicNetworkAccess is Enabled or Disabled for egress of a deployment.
  /// [endpointComputeType] Enum to determine endpoint compute type.
  /// [environmentId] ARM resource ID or AssetId of the environment specification for the endpoint deployment.
  /// [environmentVariables] Environment variables configuration for the deployment.
  /// [instanceType] Compute instance type. Default: Standard_F4s_v2.
  /// [livenessProbe] Liveness probe monitors the health of the container regularly.
  /// [model] The URI path to the model.
  /// [modelMountPath] The path to mount the model in custom container.
  /// [properties] Property dictionary. Properties can be added, but not removed or altered.
  /// [provisioningState] Provisioning state for the endpoint deployment.
  /// [readinessProbe] Readiness probe validates if the container is ready to serve traffic. The properties and defaults are the same as liveness probe.
  /// [requestSettings] Request settings for the deployment.
  /// [scaleSettings] Scale settings for the deployment.
  /// [startupProbe] Startup probe verify whether an application within a container has started successfully.
  new({
    pulumi.Input<bool?>? appInsightsEnabled,
    this.codeConfiguration,
    this.containerResourceRequirements,
    this.dataCollector,
    this.description,
    pulumi.Input<String?>? egressPublicNetworkAccess,
    required this.endpointComputeType,
    this.environmentId,
    this.environmentVariables,
    pulumi.Input<String?>? instanceType,
    this.livenessProbe,
    this.model,
    this.modelMountPath,
    this.properties,
    required this.provisioningState,
    this.readinessProbe,
    this.requestSettings,
    this.scaleSettings,
    this.startupProbe,
  }) : appInsightsEnabled = appInsightsEnabled ?? pulumi.Input.fromValue(false),
       egressPublicNetworkAccess =
           egressPublicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       instanceType = instanceType ?? pulumi.Input.fromValue('Standard_F4s_v2');

  /// Typed view of [scaleSettings].
  pulumi.Output<KubernetesOnlineDeploymentResponseScaleSettingsUnion?>?
  get scaleSettingsValue => switch (scaleSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        KubernetesOnlineDeploymentResponseScaleSettingsUnion?
      >(
        input,
        (value) => value == null
            ? null
            : KubernetesOnlineDeploymentResponseScaleSettingsUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsEnabled': ?appInsightsEnabled,
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CodeConfigurationResponse,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerResourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourceRequirementsResponse,
            Map<String, dynamic>
          >(containerResourceRequirements, (value) => value.toMap()),
      'dataCollector':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectorResponse,
            Map<String, dynamic>
          >(dataCollector, (value) => value.toMap()),
      'description': ?description,
      'egressPublicNetworkAccess': ?egressPublicNetworkAccess,
      'endpointComputeType': endpointComputeType,
      'environmentId': ?environmentId,
      'environmentVariables': ?environmentVariables,
      'instanceType': ?instanceType,
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettingsResponse,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'model': ?model,
      'modelMountPath': ?modelMountPath,
      'properties': ?properties,
      'provisioningState': provisioningState,
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettingsResponse,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'requestSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OnlineRequestSettingsResponse,
            Map<String, dynamic>
          >(requestSettings, (value) => value.toMap()),
      'scaleSettings': ?scaleSettings,
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettingsResponse,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsEnabled: pulumi.decodeOptionalInput(
        map['appInsightsEnabled'],
        pulumi.decodeBool,
      ),
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        CodeConfigurationResponse.fromMap,
      ),
      containerResourceRequirements: pulumi.decodeOptionalObjectInput(
        map['containerResourceRequirements'],
        ContainerResourceRequirementsResponse.fromMap,
      ),
      dataCollector: pulumi.decodeOptionalObjectInput(
        map['dataCollector'],
        DataCollectorResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      egressPublicNetworkAccess: pulumi.decodeOptionalInput(
        map['egressPublicNetworkAccess'],
        pulumi.decodeString,
      ),
      endpointComputeType: pulumi.decodeInput(
        map['endpointComputeType'],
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
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        ProbeSettingsResponse.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      modelMountPath: pulumi.decodeOptionalInput(
        map['modelMountPath'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ProbeSettingsResponse.fromMap,
      ),
      requestSettings: pulumi.decodeOptionalObjectInput(
        map['requestSettings'],
        OnlineRequestSettingsResponse.fromMap,
      ),
      scaleSettings: pulumi.decodeOptionalInput(
        map['scaleSettings'],
        (value) => value,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        ProbeSettingsResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'scaleType' wire property.
sealed class KubernetesOnlineDeploymentResponseScaleSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    KubernetesOnlineDeploymentResponseScaleSettingsUnion item => item,
    DefaultScaleSettingsResponse item =>
      KubernetesOnlineDeploymentResponseScaleSettingsUnionAsDefaultScaleSettingsResponse(
        item,
      ),
    TargetUtilizationScaleSettingsResponse item =>
      KubernetesOnlineDeploymentResponseScaleSettingsUnionAsTargetUtilizationScaleSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      KubernetesOnlineDeploymentResponseScaleSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid KubernetesOnlineDeploymentResponseScaleSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['scaleType']) {
    'Default' =>
      KubernetesOnlineDeploymentResponseScaleSettingsUnionAsDefaultScaleSettingsResponse(
        DefaultScaleSettingsResponse.fromMap(map),
      ),
    'TargetUtilization' =>
      KubernetesOnlineDeploymentResponseScaleSettingsUnionAsTargetUtilizationScaleSettingsResponse(
        TargetUtilizationScaleSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown KubernetesOnlineDeploymentResponseScaleSettingsUnion discriminator',
    ),
  };
}

final class const KubernetesOnlineDeploymentResponseScaleSettingsUnionAsDefaultScaleSettingsResponse(
  final DefaultScaleSettingsResponse value,
) extends KubernetesOnlineDeploymentResponseScaleSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'scaleType': 'Default', ...value.toMap()};
}

final class const KubernetesOnlineDeploymentResponseScaleSettingsUnionAsTargetUtilizationScaleSettingsResponse(
  final TargetUtilizationScaleSettingsResponse value,
) extends KubernetesOnlineDeploymentResponseScaleSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'scaleType': 'TargetUtilization',
    ...value.toMap(),
  };
}
