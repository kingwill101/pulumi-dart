// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_clusters_cloud_vm_cluster_identity_connector.dart';
import 'get_cloud_vm_clusters_cloud_vm_cluster_property.dart';

class const GetCloudVmClustersCloudVmCluster({
  /// The name of the backup OdbSubnet associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  required final pulumi.Input<String> backupOdbSubnet,

  /// CIDR range of the backup subnet.
  required final pulumi.Input<String> backupSubnetCidr,

  /// Network settings. CIDR to use for cluster IP allocation.
  required final pulumi.Input<String> cidr,

  /// The ID of the VM Cluster to create. This value is restricted
  /// to (^a-z?$) and must be a maximum of 63
  /// characters in length. The value must start with a letter and end with
  /// a letter or a number.
  required final pulumi.Input<String> cloudVmClusterId,

  /// The date and time that the VM cluster was created.
  required final pulumi.Input<String> createTime,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// Whether Terraform will be prevented from destroying the cluster. Deleting this cluster via terraform destroy or terraform apply will only succeed if this field is false in the Terraform state.
  required final pulumi.Input<bool> deletionProtection,

  /// User friendly name for this resource.
  required final pulumi.Input<String> displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  required final pulumi.Input<Map<String, String>> effectiveLabels,

  /// The name of the Exadata Infrastructure resource on which VM cluster
  /// resource is created, in the following format:
  /// projects/{project}/locations/{region}/cloudExadataInfrastuctures/{cloud_extradata_infrastructure}
  required final pulumi.Input<String> exadataInfrastructure,

  /// The name of ExascaleDbStorageVault associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/exascaleDbStorageVaults/{exascale_db_storage_vault}
  required final pulumi.Input<String> exascaleDbStorageVault,

  /// GCP location where Oracle Exadata is hosted. It is same as GCP Oracle zone
  /// of Exadata infrastructure.
  required final pulumi.Input<String> gcpOracleZone,

  /// The identity connector details which will allow OCI to securely access
  /// the resources in the customer project.
  required final pulumi.Input<
    List<GetCloudVmClustersCloudVmClusterIdentityConnector>
  >
  identityConnectors,

  /// Labels or tags associated with the VM Cluster.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// Identifier. The name of the VM Cluster resource with the format:
  /// projects/{project}/locations/{region}/cloudVmClusters/{cloud_vm_cluster}
  required final pulumi.Input<String> name,

  /// The name of the VPC network.
  /// Format: projects/{project}/global/networks/{network}
  required final pulumi.Input<String> network,

  /// The name of the OdbDnsZone for using custom domain name for the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbDnsZones/{odb_dns_zone}
  required final pulumi.Input<String> odbDnsZone,

  /// The name of the OdbNetwork associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}
  /// It is optional but if specified, this should match the parent ODBNetwork of
  /// the odbSubnet and backup_odb_subnet.
  required final pulumi.Input<String> odbNetwork,

  /// The name of the OdbSubnet associated with the VM Cluster for
  /// IP allocation. Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  required final pulumi.Input<String> odbSubnet,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// Various properties and settings associated with Exadata VM cluster.
  required final pulumi.Input<List<GetCloudVmClustersCloudVmClusterProperty>>
  properties,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  required final pulumi.Input<Map<String, String>> pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupOdbSubnet': backupOdbSubnet,
      'backupSubnetCidr': backupSubnetCidr,
      'cidr': cidr,
      'cloudVmClusterId': cloudVmClusterId,
      'createTime': createTime,
      'deletionPolicy': deletionPolicy,
      'deletionProtection': deletionProtection,
      'displayName': displayName,
      'effectiveLabels': effectiveLabels,
      'exadataInfrastructure': exadataInfrastructure,
      'exascaleDbStorageVault': exascaleDbStorageVault,
      'gcpOracleZone': gcpOracleZone,
      'identityConnectors':
          pulumi.Input.mapInputValue<
            List<GetCloudVmClustersCloudVmClusterIdentityConnector>,
            List<Map<String, dynamic>>
          >(
            identityConnectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudVmClustersCloudVmClusterIdentityConnector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': labels,
      'location': location,
      'name': name,
      'network': network,
      'odbDnsZone': odbDnsZone,
      'odbNetwork': odbNetwork,
      'odbSubnet': odbSubnet,
      'project': project,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetCloudVmClustersCloudVmClusterProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudVmClustersCloudVmClusterProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupOdbSubnet: pulumi.decodeInput(
        map['backupOdbSubnet'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeInput(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      cloudVmClusterId: pulumi.decodeInput(
        map['cloudVmClusterId'],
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
      exadataInfrastructure: pulumi.decodeInput(
        map['exadataInfrastructure'],
        pulumi.decodeString,
      ),
      exascaleDbStorageVault: pulumi.decodeInput(
        map['exascaleDbStorageVault'],
        pulumi.decodeString,
      ),
      gcpOracleZone: pulumi.decodeInput(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      identityConnectors: pulumi.decodeInput(
        map['identityConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClustersCloudVmClusterIdentityConnector.fromMap,
        ),
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      odbDnsZone: pulumi.decodeInput(map['odbDnsZone'], pulumi.decodeString),
      odbNetwork: pulumi.decodeInput(map['odbNetwork'], pulumi.decodeString),
      odbSubnet: pulumi.decodeInput(map['odbSubnet'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClustersCloudVmClusterProperty.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
