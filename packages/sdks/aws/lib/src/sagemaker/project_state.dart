// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_service_catalog_provisioning_details.dart';

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// ARN assigned by AWS to this Project.
  final pulumi.Input<String?>? arn,

  /// A description for the project.
  final pulumi.Input<String?>? projectDescription,

  /// The ID of the project.
  final pulumi.Input<String?>? projectId,

  /// The name of the Project.
  final pulumi.Input<String?>? projectName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The product ID and provisioning artifact ID to provision a service catalog. See Service Catalog Provisioning Details below.
  final pulumi.Input<ProjectServiceCatalogProvisioningDetails?>?
  serviceCatalogProvisioningDetails,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'projectDescription': ?projectDescription,
      'projectId': ?projectId,
      'projectName': ?projectName,
      'region': ?region,
      'serviceCatalogProvisioningDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectServiceCatalogProvisioningDetails,
            Map<String, dynamic>
          >(serviceCatalogProvisioningDetails, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      projectDescription: pulumi.decodeOptionalInput(
        map['projectDescription'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceCatalogProvisioningDetails: pulumi.decodeOptionalObjectInput(
        map['serviceCatalogProvisioningDetails'],
        ProjectServiceCatalogProvisioningDetails.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
