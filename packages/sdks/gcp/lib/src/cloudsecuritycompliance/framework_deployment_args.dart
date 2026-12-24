// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_deployment_cloud_control_metadata.dart';
import 'framework_deployment_framework.dart';
import 'framework_deployment_target_resource_config.dart';

/// {@template pulumi_cloudsecuritycompliance_framework_deployment_framework_deployment_args_doc}
/// The set of arguments for FrameworkDeployment.
/// {@endtemplate}
/// {@macro pulumi_cloudsecuritycompliance_framework_deployment_framework_deployment_args_doc}
class const FrameworkDeploymentArgs({
  /// Deployment mode and parameters for each of the Cloud Controls in
  /// the framework. Every Cloud Control in the framework must have a
  /// CloudControlMetadata.
  /// Structure is documented below.
  required final pulumi.Input<List<FrameworkDeploymentCloudControlMetadata>>
  cloudControlMetadatas,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User provided description of the Framework deployment
  final pulumi.Input<String?>? description,

  /// FrameworkReference contains the reference of a framework.
  /// Structure is documented below.
  required final pulumi.Input<FrameworkDeploymentFramework> framework,

  /// User provided identifier. It should be unique in scope of a parent.
  /// This is optional and if not provided, a random UUID will be generated.
  required final pulumi.Input<String> frameworkDeploymentId,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// (Optional, Deprecated)
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  ///
  /// &gt; **Warning:** Use `parent` instead.
  final pulumi.Input<String?>? organization,

  /// The parent resource in which to create the resource.
  /// Must be in one of the following formats:
  /// * `projects/{{project}}`
  /// * `organizations/{{organization}}`
  final pulumi.Input<String?>? parent,

  /// TargetResourceConfig contains either the name of the targetResource or
  /// contains the config to create a new target_resource.
  /// Structure is documented below.
  required final pulumi.Input<FrameworkDeploymentTargetResourceConfig>
  targetResourceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudControlMetadatas':
          pulumi.Input.mapInputValue<
            List<FrameworkDeploymentCloudControlMetadata>,
            List<Map<String, dynamic>>
          >(
            cloudControlMetadatas,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkDeploymentCloudControlMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'framework':
          pulumi.Input.mapInputValue<
            FrameworkDeploymentFramework,
            Map<String, dynamic>
          >(framework, (value) => value.toMap()),
      'frameworkDeploymentId': frameworkDeploymentId,
      'location': ?location,
      'organization': ?organization,
      'parent': ?parent,
      'targetResourceConfig':
          pulumi.Input.mapInputValue<
            FrameworkDeploymentTargetResourceConfig,
            Map<String, dynamic>
          >(targetResourceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudControlMetadatas: pulumi.decodeInput(
        map['cloudControlMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          FrameworkDeploymentCloudControlMetadata.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      framework: pulumi.decodeObjectInput(
        map['framework'],
        FrameworkDeploymentFramework.fromMap,
      ),
      frameworkDeploymentId: pulumi.decodeInput(
        map['frameworkDeploymentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      targetResourceConfig: pulumi.decodeObjectInput(
        map['targetResourceConfig'],
        FrameworkDeploymentTargetResourceConfig.fromMap,
      ),
    );
  }
}
