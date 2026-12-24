// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exascale_db_storage_vaults_exascale_db_storage_vault_property.dart';

class const GetExascaleDbStorageVaultsExascaleDbStorageVault({
  /// The date and time when the ExascaleDbStorageVault was created.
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

  /// The display name for the ExascaleDbStorageVault. The name does not have to
  /// be unique within your project. The name must be 1-255 characters long and
  /// can only contain alphanumeric characters.
  required final pulumi.Input<String> displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// The ID of the subscription entitlement associated with the
  /// ExascaleDbStorageVault.
  required final pulumi.Input<String> entitlementId,

  /// The Exadata Infrastructure resource on which ExascaleDbStorageVault resource is created.
  /// In the format: projects/{project}/locations/{region}/cloudExadataInfrastructures/{cloud_extradata_infrastructure}
  required final pulumi.Input<String> exadataInfrastructure,

  /// The ID of the ExascaleDbStorageVault to create. This value is
  /// restricted to (^a-z?$) and must be a maximum of
  /// 63 characters in length. The value must start with a letter and end with a
  /// letter or a number.
  required final pulumi.Input<String> exascaleDbStorageVaultId,

  /// The GCP Oracle zone where Oracle ExascaleDbStorageVault is hosted.
  /// Example: us-east4-b-r2.
  /// If not specified, the system will pick a zone based on availability.
  required final pulumi.Input<String> gcpOracleZone,

  /// The labels or tags associated with the ExascaleDbStorageVault.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// Identifier. The resource name of the ExascaleDbStorageVault.
  /// Format:
  /// projects/{project}/locations/{location}/exascaleDbStorageVaults/{exascale_db_storage_vault}
  required final pulumi.Input<String> name,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The properties of the ExascaleDbStorageVault.
  /// next ID: 12
  required final pulumi.Input<
    List<GetExascaleDbStorageVaultsExascaleDbStorageVaultProperty>
  >
  properties,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'displayName': displayName,
      'effectiveLabels': effectiveLabels,
      'entitlementId': entitlementId,
      'exadataInfrastructure': exadataInfrastructure,
      'exascaleDbStorageVaultId': exascaleDbStorageVaultId,
      'gcpOracleZone': gcpOracleZone,
      'labels': labels,
      'location': location,
      'name': name,
      'project': project,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetExascaleDbStorageVaultsExascaleDbStorageVaultProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetExascaleDbStorageVaultsExascaleDbStorageVaultProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      exadataInfrastructure: pulumi.decodeInput(
        map['exadataInfrastructure'],
        pulumi.decodeString,
      ),
      exascaleDbStorageVaultId: pulumi.decodeInput(
        map['exascaleDbStorageVaultId'],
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
          GetExascaleDbStorageVaultsExascaleDbStorageVaultProperty.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
