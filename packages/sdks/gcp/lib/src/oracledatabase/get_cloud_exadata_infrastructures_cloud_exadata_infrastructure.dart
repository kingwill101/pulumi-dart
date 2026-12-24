// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure_property.dart';

class const GetCloudExadataInfrastructuresCloudExadataInfrastructure({
  /// The ID of the Exadata Infrastructure to create. This value is restricted
  /// to (^a-z?$) and must be a maximum of 63
  /// characters in length. The value must start with a letter and end with
  /// a letter or a number.
  required final pulumi.Input<String> cloudExadataInfrastructureId,

  /// The date and time that the Exadata Infrastructure was created.
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Whether or not to allow Terraform to destroy the instance. Unless this field is set to false in Terraform state, a terraform destroy or terraform apply that would delete the instance will fail.
  required final pulumi.Input<bool> deletionProtection,

  /// User friendly name for this resource.
  required final pulumi.Input<String> displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// Entitlement ID of the private offer against which this infrastructure
  /// resource is provisioned.
  required final pulumi.Input<String> entitlementId,

  /// GCP location where Oracle Exadata is hosted.
  required final pulumi.Input<String> gcpOracleZone,

  /// Labels or tags associated with the resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// Identifier. The name of the Exadata Infrastructure resource with the following format:
  /// projects/{project}/locations/{region}/cloudExadataInfrastructures/{cloud_exadata_infrastructure}
  required final pulumi.Input<String> name,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// Various properties of Exadata Infrastructure.
  required final pulumi.Input<
    List<GetCloudExadataInfrastructuresCloudExadataInfrastructureProperty>
  >
  properties,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureId': cloudExadataInfrastructureId,
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'displayName': displayName,
      'effectiveLabels': effectiveLabels,
      'entitlementId': entitlementId,
      'gcpOracleZone': gcpOracleZone,
      'labels': labels,
      'location': location,
      'name': name,
      'project': project,
      'properties':
          pulumi.Input.mapInputValue<
            List<
              GetCloudExadataInfrastructuresCloudExadataInfrastructureProperty
            >,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructuresCloudExadataInfrastructureProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureId: pulumi.decodeInput(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entitlementId: pulumi.decodeInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      gcpOracleZone: pulumi.decodeInput(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructuresCloudExadataInfrastructureProperty
              .fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
