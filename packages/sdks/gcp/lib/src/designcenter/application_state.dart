// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_app_parameter.dart';
import 'application_attributes.dart';
import 'application_component_parameter.dart';
import 'application_composite_application_parameters.dart';
import 'application_connection_config.dart';
import 'application_deployment_metadata.dart';
import 'application_deployment_target.dart';
import 'application_roles_apis_config.dart';
import 'application_scope.dart';
import 'application_source.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// A list of parameters to attach to the deployment source object, which is
  /// a catalog entry or an application template snapshot. When unset, the API
  /// fills these in from the application template.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationAppParameter>?>? appParameters,

  /// AppHub application URI.
  final pulumi.Input<String?>? apphubApplication,

  /// The ID of the application.
  final pulumi.Input<String?>? applicationId,

  /// Attributes of the App Hub application.
  /// Structure is documented below.
  final pulumi.Input<ApplicationAttributes?>? attributes,

  /// A list of component parameters to associate with the application. When
  /// unset, the API fills these in from the application template.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationComponentParameter>?>? componentParameters,

  /// Parameters that are required for composite applications.
  /// Structure is documented below.
  final pulumi.Input<ApplicationCompositeApplicationParameters?>?
  compositeApplicationParameters,

  /// Connection configurations for the application. When the application is
  /// created or its source changes, the API sets these from the connections
  /// in the application template.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationConnectionConfig>?>? connectionConfigs,

  /// Create time.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Deployment metadata of the application.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationDeploymentMetadata>?>? deploymentMetadatas,

  /// Deployment project.
  final pulumi.Input<String?>? deploymentProject,

  /// Deployment region.
  final pulumi.Input<String?>? deploymentRegion,

  /// The deployment target of the application.
  /// Structure is documented below.
  final pulumi.Input<ApplicationDeploymentTarget?>? deploymentTarget,

  /// Description of the application.
  final pulumi.Input<String?>? description,

  /// Display name.
  final pulumi.Input<String?>? displayName,

  /// The location of the space.
  final pulumi.Input<String?>? location,

  /// Name of the application.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Project-specific configurations required to deploy the application,
  /// including IAM roles and APIs. When unset, the API fills in the roles and
  /// APIs that the deployment needs.
  /// Structure is documented below.
  final pulumi.Input<List<ApplicationRolesApisConfig>?>? rolesApisConfigs,

  /// AppHub Scope for the application.
  /// Structure is documented below.
  final pulumi.Input<ApplicationScope?>? scope,

  /// Service account for deployment.
  final pulumi.Input<String?>? serviceAccount,

  /// DeploymentSource for the application.
  /// Structure is documented below.
  final pulumi.Input<ApplicationSource?>? source,

  /// The space for the application.
  final pulumi.Input<String?>? space,

  /// State of the application.
  final pulumi.Input<String?>? state,

  /// Update time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationAppParameter>,
            List<Map<String, dynamic>>
          >(
            appParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAppParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apphubApplication': ?apphubApplication,
      'applicationId': ?applicationId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'componentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationComponentParameter>,
            List<Map<String, dynamic>>
          >(
            componentParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationComponentParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'compositeApplicationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationCompositeApplicationParameters,
            Map<String, dynamic>
          >(compositeApplicationParameters, (value) => value.toMap()),
      'connectionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationConnectionConfig>,
            List<Map<String, dynamic>>
          >(
            connectionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationConnectionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deploymentMetadatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDeploymentMetadata>,
            List<Map<String, dynamic>>
          >(
            deploymentMetadatas,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDeploymentMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentProject': ?deploymentProject,
      'deploymentRegion': ?deploymentRegion,
      'deploymentTarget':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationDeploymentTarget,
            Map<String, dynamic>
          >(deploymentTarget, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rolesApisConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationRolesApisConfig>,
            List<Map<String, dynamic>>
          >(
            rolesApisConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationRolesApisConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'space': ?space,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appParameters: pulumi.decodeOptionalInput(
        map['appParameters'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationAppParameter.fromMap),
      ),
      apphubApplication: pulumi.decodeOptionalInput(
        map['apphubApplication'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        ApplicationAttributes.fromMap,
      ),
      componentParameters: pulumi.decodeOptionalInput(
        map['componentParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationComponentParameter.fromMap,
        ),
      ),
      compositeApplicationParameters: pulumi.decodeOptionalObjectInput(
        map['compositeApplicationParameters'],
        ApplicationCompositeApplicationParameters.fromMap,
      ),
      connectionConfigs: pulumi.decodeOptionalInput(
        map['connectionConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationConnectionConfig.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deploymentMetadatas: pulumi.decodeOptionalInput(
        map['deploymentMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDeploymentMetadata.fromMap,
        ),
      ),
      deploymentProject: pulumi.decodeOptionalInput(
        map['deploymentProject'],
        pulumi.decodeString,
      ),
      deploymentRegion: pulumi.decodeOptionalInput(
        map['deploymentRegion'],
        pulumi.decodeString,
      ),
      deploymentTarget: pulumi.decodeOptionalObjectInput(
        map['deploymentTarget'],
        ApplicationDeploymentTarget.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rolesApisConfigs: pulumi.decodeOptionalInput(
        map['rolesApisConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationRolesApisConfig.fromMap),
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        ApplicationScope.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ApplicationSource.fromMap,
      ),
      space: pulumi.decodeOptionalInput(map['space'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
