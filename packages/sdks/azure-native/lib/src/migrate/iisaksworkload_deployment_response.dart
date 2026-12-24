// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksdeployment_properties_response.dart';
import 'aksdeployment_specification_response.dart';
import 'app_insight_monitoring_properties_response.dart';
import 'automation_artifact_response.dart';
import 'binding_response.dart';
import 'container_image_properties_response.dart';
import 'deployed_resources_properties_response.dart';
import 'gmsa_authentication_properties_response.dart';
import 'resource_requirements_response.dart';
import 'web_application_configuration_response.dart';
import 'web_application_directory_response.dart';

/// IIS AKS workload deployment.
class const IISAKSWorkloadDeploymentResponse({
  /// Class for GMSA authentication details to configure Active Directory connectivity.
  final pulumi.Input<GmsaAuthenticationPropertiesResponse?>?
  authenticationProperties,

  /// Class for automation artifact.
  final pulumi.Input<AutomationArtifactResponse?>? automationArtifactProperties,

  /// Gets or sets the bindings for the application.
  final pulumi.Input<List<BindingResponse>?>? bindings,

  /// Gets or sets the build container images.
  final pulumi.Input<List<ContainerImagePropertiesResponse>?>?
  buildContainerImages,

  /// Class for AKSDeployment Properties.
  final pulumi.Input<AKSDeploymentPropertiesResponse?>? clusterProperties,

  /// Gets or sets application configuration.
  final pulumi.Input<List<WebApplicationConfigurationResponse>?>?
  configurations,

  /// Class for container image properties.
  final pulumi.Input<ContainerImagePropertiesResponse?>?
  containerImageProperties,

  /// Gets or sets the deployment history.
  required final pulumi.Input<List<DeployedResourcesPropertiesResponse>>
  deploymentHistory,

  /// Gets or sets the deployment name prefix.
  final pulumi.Input<String?>? deploymentNamePrefix,

  /// AKS Deployment Specification.
  final pulumi.Input<AKSDeploymentSpecificationResponse?>? deploymentSpec,

  /// Gets or sets application directories.
  final pulumi.Input<List<WebApplicationDirectoryResponse>?>? directories,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirementsResponse?>? limits,

  /// Class for app insight monitoring properties.
  final pulumi.Input<AppInsightMonitoringPropertiesResponse?>?
  monitoringProperties,

  /// Resource Requirements.
  final pulumi.Input<ResourceRequirementsResponse?>? requests,

  /// Gets or sets the target platform managed identity.
  final pulumi.Input<String?>? targetPlatformIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            GmsaAuthenticationPropertiesResponse,
            Map<String, dynamic>
          >(authenticationProperties, (value) => value.toMap()),
      'automationArtifactProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationArtifactResponse,
            Map<String, dynamic>
          >(automationArtifactProperties, (value) => value.toMap()),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BindingResponse>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<BindingResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'buildContainerImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerImagePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            buildContainerImages,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerImagePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AKSDeploymentPropertiesResponse,
            Map<String, dynamic>
          >(clusterProperties, (value) => value.toMap()),
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerImageProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerImagePropertiesResponse,
            Map<String, dynamic>
          >(containerImageProperties, (value) => value.toMap()),
      'deploymentHistory':
          pulumi.Input.mapInputValue<
            List<DeployedResourcesPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            deploymentHistory,
            (value) =>
                pulumi.Input.encodeList<
                  DeployedResourcesPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentNamePrefix': ?deploymentNamePrefix,
      'deploymentSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AKSDeploymentSpecificationResponse,
            Map<String, dynamic>
          >(deploymentSpec, (value) => value.toMap()),
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebApplicationDirectoryResponse>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  WebApplicationDirectoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'monitoringProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AppInsightMonitoringPropertiesResponse,
            Map<String, dynamic>
          >(monitoringProperties, (value) => value.toMap()),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'targetPlatformIdentity': ?targetPlatformIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationProperties: pulumi.decodeOptionalObjectInput(
        map['authenticationProperties'],
        GmsaAuthenticationPropertiesResponse.fromMap,
      ),
      automationArtifactProperties: pulumi.decodeOptionalObjectInput(
        map['automationArtifactProperties'],
        AutomationArtifactResponse.fromMap,
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, BindingResponse.fromMap),
      ),
      buildContainerImages: pulumi.decodeOptionalInput(
        map['buildContainerImages'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerImagePropertiesResponse.fromMap,
        ),
      ),
      clusterProperties: pulumi.decodeOptionalObjectInput(
        map['clusterProperties'],
        AKSDeploymentPropertiesResponse.fromMap,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationConfigurationResponse.fromMap,
        ),
      ),
      containerImageProperties: pulumi.decodeOptionalObjectInput(
        map['containerImageProperties'],
        ContainerImagePropertiesResponse.fromMap,
      ),
      deploymentHistory: pulumi.decodeInput(
        map['deploymentHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          DeployedResourcesPropertiesResponse.fromMap,
        ),
      ),
      deploymentNamePrefix: pulumi.decodeOptionalInput(
        map['deploymentNamePrefix'],
        pulumi.decodeString,
      ),
      deploymentSpec: pulumi.decodeOptionalObjectInput(
        map['deploymentSpec'],
        AKSDeploymentSpecificationResponse.fromMap,
      ),
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) => pulumi.decodeObjectList(
          value,
          WebApplicationDirectoryResponse.fromMap,
        ),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceRequirementsResponse.fromMap,
      ),
      monitoringProperties: pulumi.decodeOptionalObjectInput(
        map['monitoringProperties'],
        AppInsightMonitoringPropertiesResponse.fromMap,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        ResourceRequirementsResponse.fromMap,
      ),
      targetPlatformIdentity: pulumi.decodeOptionalInput(
        map['targetPlatformIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
