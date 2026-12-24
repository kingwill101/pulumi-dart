// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_vm_cluster_properties.dart';

/// {@template pulumi_oracledatabase_cloud_vm_cluster_cloud_vm_cluster_args_doc}
/// The set of arguments for CloudVmCluster.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_cloud_vm_cluster_cloud_vm_cluster_args_doc}
class const CloudVmClusterArgs({
  /// The name of the backup OdbSubnet associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  final pulumi.Input<String?>? backupOdbSubnet,

  /// CIDR range of the backup subnet.
  final pulumi.Input<String?>? backupSubnetCidr,

  /// Network settings. CIDR to use for cluster IP allocation.
  final pulumi.Input<String?>? cidr,

  /// The ID of the VM Cluster to create. This value is restricted
  /// to (^a-z?$) and must be a maximum of 63
  /// characters in length. The value must start with a letter and end with
  /// a letter or a number.
  required final pulumi.Input<String> cloudVmClusterId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the cluster. Deleting this cluster via terraform destroy or pulumi up will only succeed if this field is false in the Terraform state.
  final pulumi.Input<bool?>? deletionProtection,

  /// User friendly name for this resource.
  final pulumi.Input<String?>? displayName,

  /// The name of the Exadata Infrastructure resource on which VM cluster
  /// resource is created, in the following format:
  /// projects/{project}/locations/{region}/cloudExadataInfrastuctures/{cloud_extradata_infrastructure}
  required final pulumi.Input<String> exadataInfrastructure,

  /// The name of ExascaleDbStorageVault associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/exascaleDbStorageVaults/{exascale_db_storage_vault}
  final pulumi.Input<String?>? exascaleDbStorageVault,

  /// Labels or tags associated with the VM Cluster.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. See documentation for resource type `oracledatabase.googleapis.com/DbNode`.
  required final pulumi.Input<String> location,

  /// The name of the VPC network.
  /// Format: projects/{project}/global/networks/{network}
  final pulumi.Input<String?>? network,

  /// The name of the OdbDnsZone for using custom domain name for the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbDnsZones/{odb_dns_zone}
  final pulumi.Input<String?>? odbDnsZone,

  /// The name of the OdbNetwork associated with the VM Cluster.
  /// Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}
  /// It is optional but if specified, this should match the parent ODBNetwork of
  /// the odbSubnet and backup_odb_subnet.
  final pulumi.Input<String?>? odbNetwork,

  /// The name of the OdbSubnet associated with the VM Cluster for
  /// IP allocation. Format:
  /// projects/{project}/locations/{location}/odbNetworks/{odb_network}/odbSubnets/{odb_subnet}
  final pulumi.Input<String?>? odbSubnet,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Various properties and settings associated with Exadata VM cluster.
  /// Structure is documented below.
  final pulumi.Input<CloudVmClusterProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupOdbSubnet': ?backupOdbSubnet,
      'backupSubnetCidr': ?backupSubnetCidr,
      'cidr': ?cidr,
      'cloudVmClusterId': cloudVmClusterId,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'exadataInfrastructure': exadataInfrastructure,
      'exascaleDbStorageVault': ?exascaleDbStorageVault,
      'labels': ?labels,
      'location': location,
      'network': ?network,
      'odbDnsZone': ?odbDnsZone,
      'odbNetwork': ?odbNetwork,
      'odbSubnet': ?odbSubnet,
      'project': ?project,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupOdbSubnet: pulumi.decodeOptionalInput(
        map['backupOdbSubnet'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeOptionalInput(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      cloudVmClusterId: pulumi.decodeInput(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      exadataInfrastructure: pulumi.decodeInput(
        map['exadataInfrastructure'],
        pulumi.decodeString,
      ),
      exascaleDbStorageVault: pulumi.decodeOptionalInput(
        map['exascaleDbStorageVault'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      odbDnsZone: pulumi.decodeOptionalInput(
        map['odbDnsZone'],
        pulumi.decodeString,
      ),
      odbNetwork: pulumi.decodeOptionalInput(
        map['odbNetwork'],
        pulumi.decodeString,
      ),
      odbSubnet: pulumi.decodeOptionalInput(
        map['odbSubnet'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CloudVmClusterProperties.fromMap,
      ),
    );
  }
}
