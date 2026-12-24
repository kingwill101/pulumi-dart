// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_private_cloud_circuit.dart';
import 'get_private_cloud_management_cluster.dart';

/// Result data returned by getPrivateCloud.
class const GetPrivateCloudResult({
  /// A `circuit` block as defined below.
  final List<GetPrivateCloudCircuit>? circuits,

  /// The endpoint for the VMware HCX Cloud Manager.
  final String? hcxCloudManagerEndpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Is the Azure VMware Solution Private Cloud connected to the internet?
  final bool? internetConnectionEnabled,

  /// The Azure Region where the Azure VMware Solution Private Cloud exists.
  final String? location,

  /// A `managementCluster` block as defined below.
  final List<GetPrivateCloudManagementCluster>? managementClusters,

  /// The network used to access VMware vCenter Server and NSX Manager.
  final String? managementSubnetCidr,
  final String? name,

  /// The subnet CIDR of the Azure VMware Solution Private Cloud.
  final String? networkSubnetCidr,

  /// The thumbprint of the VMware NSX Manager SSL certificate.
  final String? nsxtCertificateThumbprint,

  /// The endpoint for the VMware NSX Manager.
  final String? nsxtManagerEndpoint,

  /// The network which isused for virtual machine cold migration, cloning, and snapshot migration.
  final String? provisioningSubnetCidr,
  final String? resourceGroupName,

  /// The Name of the SKU used for this Azure VMware Solution Private Cloud.
  final String? skuName,

  /// A mapping of tags assigned to the Azure VMware Solution Private Cloud.
  final Map<String, String>? tags,

  /// The thumbprint of the VMware vCenter Server SSL certificate.
  final String? vcenterCertificateThumbprint,

  /// The endpoint for VMware vCenter Server Appliance.
  final String? vcsaEndpoint,

  /// The network which is used for live migration of virtual machines.
  final String? vmotionSubnetCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuits': ?switch (circuits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPrivateCloudCircuit, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hcxCloudManagerEndpoint': ?hcxCloudManagerEndpoint,
      'id': ?id,
      'internetConnectionEnabled': ?internetConnectionEnabled,
      'location': ?location,
      'managementClusters': ?switch (managementClusters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrivateCloudManagementCluster,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managementSubnetCidr': ?managementSubnetCidr,
      'name': ?name,
      'networkSubnetCidr': ?networkSubnetCidr,
      'nsxtCertificateThumbprint': ?nsxtCertificateThumbprint,
      'nsxtManagerEndpoint': ?nsxtManagerEndpoint,
      'provisioningSubnetCidr': ?provisioningSubnetCidr,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'vcenterCertificateThumbprint': ?vcenterCertificateThumbprint,
      'vcsaEndpoint': ?vcsaEndpoint,
      'vmotionSubnetCidr': ?vmotionSubnetCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuits: pulumi.decodeOptional(
        map['circuits'],
        (value) =>
            pulumi.decodeObjectList(value, GetPrivateCloudCircuit.fromMap),
      ),
      hcxCloudManagerEndpoint: pulumi.decodeOptional(
        map['hcxCloudManagerEndpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internetConnectionEnabled: pulumi.decodeOptional(
        map['internetConnectionEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementClusters: pulumi.decodeOptional(
        map['managementClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementCluster.fromMap,
        ),
      ),
      managementSubnetCidr: pulumi.decodeOptional(
        map['managementSubnetCidr'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSubnetCidr: pulumi.decodeOptional(
        map['networkSubnetCidr'],
        pulumi.decodeString,
      ),
      nsxtCertificateThumbprint: pulumi.decodeOptional(
        map['nsxtCertificateThumbprint'],
        pulumi.decodeString,
      ),
      nsxtManagerEndpoint: pulumi.decodeOptional(
        map['nsxtManagerEndpoint'],
        pulumi.decodeString,
      ),
      provisioningSubnetCidr: pulumi.decodeOptional(
        map['provisioningSubnetCidr'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vcenterCertificateThumbprint: pulumi.decodeOptional(
        map['vcenterCertificateThumbprint'],
        pulumi.decodeString,
      ),
      vcsaEndpoint: pulumi.decodeOptional(
        map['vcsaEndpoint'],
        pulumi.decodeString,
      ),
      vmotionSubnetCidr: pulumi.decodeOptional(
        map['vmotionSubnetCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
