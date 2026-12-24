// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_service_environment_managed_api_deployment_parameters.dart';
import 'resource_reference.dart';

/// {@template pulumi_logic_integration_service_environment_managed_api_args_doc}
/// The set of arguments for IntegrationServiceEnvironmentManagedApi.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_service_environment_managed_api_args_doc}
class const IntegrationServiceEnvironmentManagedApiArgs({
  /// The api name.
  final pulumi.Input<String?>? apiName,

  /// The integration service environment managed api deployment parameters.
  final pulumi.Input<
    IntegrationServiceEnvironmentManagedApiDeploymentParameters?
  >?
  deploymentParameters,

  /// The integration service environment reference.
  final pulumi.Input<ResourceReference?>? integrationServiceEnvironment,

  /// The integration service environment name.
  required final pulumi.Input<String> integrationServiceEnvironmentName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroup,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': ?apiName,
      'deploymentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationServiceEnvironmentManagedApiDeploymentParameters,
            Map<String, dynamic>
          >(deploymentParameters, (value) => value.toMap()),
      'integrationServiceEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(integrationServiceEnvironment, (value) => value.toMap()),
      'integrationServiceEnvironmentName': integrationServiceEnvironmentName,
      'location': ?location,
      'resourceGroup': resourceGroup,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeOptionalInput(map['apiName'], pulumi.decodeString),
      deploymentParameters: pulumi.decodeOptionalObjectInput(
        map['deploymentParameters'],
        IntegrationServiceEnvironmentManagedApiDeploymentParameters.fromMap,
      ),
      integrationServiceEnvironment: pulumi.decodeOptionalObjectInput(
        map['integrationServiceEnvironment'],
        ResourceReference.fromMap,
      ),
      integrationServiceEnvironmentName: pulumi.decodeInput(
        map['integrationServiceEnvironmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
