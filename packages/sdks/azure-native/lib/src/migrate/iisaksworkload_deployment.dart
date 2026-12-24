// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksdeployment_properties.dart';
import 'aksdeployment_specification.dart';
import 'app_insight_monitoring_properties.dart';
import 'automation_artifact.dart';
import 'binding.dart';
import 'container_image_properties.dart';
import 'gmsa_authentication_properties.dart';
import 'resource_requirements.dart';
import 'web_application_configuration.dart';
import 'web_application_directory.dart';

/// IIS AKS workload deployment.
class const IISAKSWorkloadDeployment({
  /// Class for GMSA authentication details to configure Active Directory connectivity.
  final pulumi.Input<GmsaAuthenticationProperties?>? authenticationProperties,

  /// Class for automation artifact.
  final pulumi.Input<AutomationArtifact?>? automationArtifactProperties,

  /// Gets or sets the bindings for the application.
  final pulumi.Input<List<Binding>?>? bindings,

  /// Gets or sets the build container images.
  final pulumi.Input<List<ContainerImageProperties>?>? buildContainerImages,

  /// Class for AKSDeployment Properties.
  final pulumi.Input<AKSDeploymentProperties?>? clusterProperties,

  /// Gets or sets application configuration.
  final pulumi.Input<List<WebApplicationConfiguration>?>? configurations,

  /// Class for container image properties.
  final pulumi.Input<ContainerImageProperties?>? containerImageProperties,

  /// Gets or sets the deployment name prefix.
  final pulumi.Input<String?>? deploymentNamePrefix,

  /// AKS Deployment Specification.
  final pulumi.Input<AKSDeploymentSpecification?>? deploymentSpec,

  /// Gets or sets application directories.
  final pulumi.Input<List<WebApplicationDirectory>?>? directories,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirements?>? limits,

  /// Class for app insight monitoring properties.
  final pulumi.Input<AppInsightMonitoringProperties?>? monitoringProperties,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirements?>? requests,

  /// Gets or sets the target platform managed identity.
  final pulumi.Input<String?>? targetPlatformIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GmsaAuthenticationProperties,
            Map<String, dynamic>
          >(authenticationProperties, (value) => value.toMap()),
      'automationArtifactProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationArtifact,
            Map<String, dynamic>
          >(automationArtifactProperties, (value) => value.toMap()),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<Binding>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) => pulumi.Input.encodeList<Binding, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'buildContainerImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerImageProperties>,
            List<Map<String, dynamic>>
          >(
            buildContainerImages,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerImageProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AKSDeploymentProperties,
            Map<String, dynamic>
          >(clusterProperties, (value) => value.toMap()),
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationConfiguration>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerImageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerImageProperties,
            Map<String, dynamic>
          >(containerImageProperties, (value) => value.toMap()),
      'deploymentNamePrefix': ?deploymentNamePrefix,
      'deploymentSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AKSDeploymentSpecification,
            Map<String, dynamic>
          >(deploymentSpec, (value) => value.toMap()),
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationDirectory>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'monitoringProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AppInsightMonitoringProperties,
            Map<String, dynamic>
          >(monitoringProperties, (value) => value.toMap()),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'targetPlatformIdentity': ?targetPlatformIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationProperties: pulumi.decodeOptionalObjectInput(
        map['authenticationProperties'],
        GmsaAuthenticationProperties.fromMap,
      ),
      automationArtifactProperties: pulumi.decodeOptionalObjectInput(
        map['automationArtifactProperties'],
        AutomationArtifact.fromMap,
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, Binding.fromMap),
      ),
      buildContainerImages: pulumi.decodeOptionalInput(
        map['buildContainerImages'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerImageProperties.fromMap),
      ),
      clusterProperties: pulumi.decodeOptionalObjectInput(
        map['clusterProperties'],
        AKSDeploymentProperties.fromMap,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, WebApplicationConfiguration.fromMap),
      ),
      containerImageProperties: pulumi.decodeOptionalObjectInput(
        map['containerImageProperties'],
        ContainerImageProperties.fromMap,
      ),
      deploymentNamePrefix: pulumi.decodeOptionalInput(
        map['deploymentNamePrefix'],
        pulumi.decodeString,
      ),
      deploymentSpec: pulumi.decodeOptionalObjectInput(
        map['deploymentSpec'],
        AKSDeploymentSpecification.fromMap,
      ),
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) =>
            pulumi.decodeObjectList(value, WebApplicationDirectory.fromMap),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceRequirements.fromMap,
      ),
      monitoringProperties: pulumi.decodeOptionalObjectInput(
        map['monitoringProperties'],
        AppInsightMonitoringProperties.fromMap,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        ResourceRequirements.fromMap,
      ),
      targetPlatformIdentity: pulumi.decodeOptionalInput(
        map['targetPlatformIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
