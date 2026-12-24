// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_service_catalog_provisioning_details.dart';

/// {@template pulumi_sagemaker_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_project_project_args_doc}
class const ProjectArgs({
  /// A description for the project.
  final pulumi.Input<String?>? projectDescription,

  /// The name of the Project.
  required final pulumi.Input<String> projectName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The product ID and provisioning artifact ID to provision a service catalog. See Service Catalog Provisioning Details below.
  required final pulumi.Input<ProjectServiceCatalogProvisioningDetails>
  serviceCatalogProvisioningDetails,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectDescription': ?projectDescription,
      'projectName': projectName,
      'region': ?region,
      'serviceCatalogProvisioningDetails':
          pulumi.Input.mapInputValue<
            ProjectServiceCatalogProvisioningDetails,
            Map<String, dynamic>
          >(serviceCatalogProvisioningDetails, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectDescription: pulumi.decodeOptionalInput(
        map['projectDescription'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCatalogProvisioningDetails: pulumi.decodeObjectInput(
        map['serviceCatalogProvisioningDetails'],
        ProjectServiceCatalogProvisioningDetails.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
