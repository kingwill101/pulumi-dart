import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_configuration.dart';
import 'container_resource_requirements.dart';
import 'data_collector.dart';
import 'default_scale_settings.dart';
import 'online_request_settings.dart';
import 'probe_settings.dart';
import 'target_utilization_scale_settings.dart';

/// Properties specific to a KubernetesOnlineDeployment.
class KubernetesOnlineDeployment {
  /// If true, enables Application Insights logging.
  final pulumi.Input<bool?>? appInsightsEnabled;

  /// Code configuration for the endpoint deployment.
  final pulumi.Input<CodeConfiguration?>? codeConfiguration;

  /// The resource requirements for the container (cpu and memory).
  final pulumi.Input<ContainerResourceRequirements?>?
  containerResourceRequirements;

  /// The mdc configuration, we disable mdc when it's null.
  final pulumi.Input<DataCollector?>? dataCollector;

  /// Description of the endpoint deployment.
  final pulumi.Input<String?>? description;

  /// Enum to determine whether PublicNetworkAccess is Enabled or Disabled for egress of a deployment.
  final pulumi.Input<dynamic>? egressPublicNetworkAccess;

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
  final pulumi.Input<ProbeSettings?>? livenessProbe;

  /// The URI path to the model.
  final pulumi.Input<String?>? model;

  /// The path to mount the model in custom container.
  final pulumi.Input<String?>? modelMountPath;

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Readiness probe validates if the container is ready to serve traffic. The properties and defaults are the same as liveness probe.
  final pulumi.Input<ProbeSettings?>? readinessProbe;

  /// Request settings for the deployment.
  final pulumi.Input<OnlineRequestSettings?>? requestSettings;

  /// Scale settings for the deployment.
  /// If it is null or not provided,
  /// it defaults to TargetUtilizationScaleSettings for KubernetesOnlineDeployment
  /// and to DefaultScaleSettings for ManagedOnlineDeployment.
  final pulumi.Input<dynamic>? scaleSettings;

  /// Startup probe verify whether an application within a container has started successfully.
  final pulumi.Input<ProbeSettings?>? startupProbe;

  /// Creates a new [KubernetesOnlineDeployment].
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
    pulumi.Input<dynamic>? egressPublicNetworkAccess,
    required this.endpointComputeType,
    this.environmentId,
    this.environmentVariables,
    pulumi.Input<String?>? instanceType,
    this.livenessProbe,
    this.model,
    this.modelMountPath,
    this.properties,
    this.readinessProbe,
    this.requestSettings,
    this.scaleSettings,
    this.startupProbe,
  }) : appInsightsEnabled = appInsightsEnabled ?? pulumi.Input.fromValue(false),
       egressPublicNetworkAccess =
           egressPublicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       instanceType = instanceType ?? pulumi.Input.fromValue('Standard_F4s_v2');

  /// Typed view of [scaleSettings].
  pulumi.Output<KubernetesOnlineDeploymentScaleSettingsUnion?>?
  get scaleSettingsValue => switch (scaleSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<KubernetesOnlineDeploymentScaleSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : KubernetesOnlineDeploymentScaleSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsEnabled': ?appInsightsEnabled,
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'containerResourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourceRequirements,
            Map<String, dynamic>
          >(containerResourceRequirements, (value) => value.toMap()),
      'dataCollector':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollector,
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
            ProbeSettings,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'model': ?model,
      'modelMountPath': ?modelMountPath,
      'properties': ?properties,
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettings,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'requestSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OnlineRequestSettings,
            Map<String, dynamic>
          >(requestSettings, (value) => value.toMap()),
      'scaleSettings': ?scaleSettings,
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettings,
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
        CodeConfiguration.fromMap,
      ),
      containerResourceRequirements: pulumi.decodeOptionalObjectInput(
        map['containerResourceRequirements'],
        ContainerResourceRequirements.fromMap,
      ),
      dataCollector: pulumi.decodeOptionalObjectInput(
        map['dataCollector'],
        DataCollector.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      egressPublicNetworkAccess: pulumi.decodeOptionalInput(
        map['egressPublicNetworkAccess'],
        (value) => value,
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
        ProbeSettings.fromMap,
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
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ProbeSettings.fromMap,
      ),
      requestSettings: pulumi.decodeOptionalObjectInput(
        map['requestSettings'],
        OnlineRequestSettings.fromMap,
      ),
      scaleSettings: pulumi.decodeOptionalInput(
        map['scaleSettings'],
        (value) => value,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        ProbeSettings.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'scaleType' wire property.
sealed class KubernetesOnlineDeploymentScaleSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    KubernetesOnlineDeploymentScaleSettingsUnion item => item,
    DefaultScaleSettings item =>
      KubernetesOnlineDeploymentScaleSettingsUnionAsDefaultScaleSettings(item),
    TargetUtilizationScaleSettings item =>
      KubernetesOnlineDeploymentScaleSettingsUnionAsTargetUtilizationScaleSettings(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      KubernetesOnlineDeploymentScaleSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid KubernetesOnlineDeploymentScaleSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['scaleType']) {
    'Default' =>
      KubernetesOnlineDeploymentScaleSettingsUnionAsDefaultScaleSettings(
        DefaultScaleSettings.fromMap(map),
      ),
    'TargetUtilization' =>
      KubernetesOnlineDeploymentScaleSettingsUnionAsTargetUtilizationScaleSettings(
        TargetUtilizationScaleSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown KubernetesOnlineDeploymentScaleSettingsUnion discriminator',
    ),
  };
}

final class const KubernetesOnlineDeploymentScaleSettingsUnionAsDefaultScaleSettings(
  final DefaultScaleSettings value,
) extends KubernetesOnlineDeploymentScaleSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'scaleType': 'Default', ...value.toMap()};
}

final class const KubernetesOnlineDeploymentScaleSettingsUnionAsTargetUtilizationScaleSettings(
  final TargetUtilizationScaleSettings value,
) extends KubernetesOnlineDeploymentScaleSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'scaleType': 'TargetUtilization',
    ...value.toMap(),
  };
}
