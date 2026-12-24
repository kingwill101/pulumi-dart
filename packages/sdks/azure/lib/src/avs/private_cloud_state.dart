// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_cloud_circuit.dart';
import 'private_cloud_management_cluster.dart';

/// Input properties used for looking up and filtering PrivateCloud resources.
class const PrivateCloudState({
  /// A `circuit` block as defined below.
  final pulumi.Input<List<PrivateCloudCircuit>?>? circuits,

  /// The endpoint for the VMware HCX Cloud Manager.
  final pulumi.Input<String?>? hcxCloudManagerEndpoint,

  /// Is the Azure VMware Solution Private Cloud connected to the internet? This field can not be updated with `management_cluster[0].size` together.
  /// &gt; **Note:** `internetConnectionEnabled` and `management_cluster[0].size` cannot be updated at the same time.
  final pulumi.Input<bool?>? internetConnectionEnabled,

  /// The Azure Region where the Azure VMware Solution Private Cloud should exist. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? location,

  /// A `managementCluster` block as defined below.
  /// &gt; **Note:** `internetConnectionEnabled` and `management_cluster[0].size` cannot be updated at the same time.
  final pulumi.Input<PrivateCloudManagementCluster?>? managementCluster,

  /// The network used to access VMware vCenter Server and NSX Manager.
  final pulumi.Input<String?>? managementSubnetCidr,

  /// The name which should be used for this Azure VMware Solution Private Cloud. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? name,

  /// The subnet which should be unique across virtual network in your subscription as well as on-premise. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? networkSubnetCidr,

  /// The thumbprint of the VMware NSX Manager SSL certificate.
  final pulumi.Input<String?>? nsxtCertificateThumbprint,

  /// The endpoint for the VMware NSX Manager.
  final pulumi.Input<String?>? nsxtManagerEndpoint,

  /// The password of the VMware NSX Manager cloudadmin. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? nsxtPassword,

  /// The network which is used for virtual machine cold migration, cloning, and snapshot migration.
  final pulumi.Input<String?>? provisioningSubnetCidr,

  /// The name of the Resource Group where the Azure VMware Solution Private Cloud should exist. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Name of the SKU used for this Azure VMware Solution Private Cloud. Possible values are `av20`, `av36`, `av36t`, `av36p`, `av36pt`, `av48`, `av48t`, `av52`, `av52t`, and `av64`. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the Azure VMware Solution Private Cloud.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The thumbprint of the VMware vCenter Server SSL certificate.
  final pulumi.Input<String?>? vcenterCertificateThumbprint,

  /// The password of the VMware vCenter Server cloudadmin. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? vcenterPassword,

  /// The endpoint for VMware vCenter Server Appliance.
  final pulumi.Input<String?>? vcsaEndpoint,

  /// The network which is used for live migration of virtual machines.
  final pulumi.Input<String?>? vmotionSubnetCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuits':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateCloudCircuit>,
            List<Map<String, dynamic>>
          >(
            circuits,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateCloudCircuit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hcxCloudManagerEndpoint': ?hcxCloudManagerEndpoint,
      'internetConnectionEnabled': ?internetConnectionEnabled,
      'location': ?location,
      'managementCluster':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateCloudManagementCluster,
            Map<String, dynamic>
          >(managementCluster, (value) => value.toMap()),
      'managementSubnetCidr': ?managementSubnetCidr,
      'name': ?name,
      'networkSubnetCidr': ?networkSubnetCidr,
      'nsxtCertificateThumbprint': ?nsxtCertificateThumbprint,
      'nsxtManagerEndpoint': ?nsxtManagerEndpoint,
      'nsxtPassword': ?nsxtPassword,
      'provisioningSubnetCidr': ?provisioningSubnetCidr,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'vcenterCertificateThumbprint': ?vcenterCertificateThumbprint,
      'vcenterPassword': ?vcenterPassword,
      'vcsaEndpoint': ?vcsaEndpoint,
      'vmotionSubnetCidr': ?vmotionSubnetCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuits: pulumi.decodeOptionalInput(
        map['circuits'],
        (value) => pulumi.decodeObjectList(value, PrivateCloudCircuit.fromMap),
      ),
      hcxCloudManagerEndpoint: pulumi.decodeOptionalInput(
        map['hcxCloudManagerEndpoint'],
        pulumi.decodeString,
      ),
      internetConnectionEnabled: pulumi.decodeOptionalInput(
        map['internetConnectionEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementCluster: pulumi.decodeOptionalObjectInput(
        map['managementCluster'],
        PrivateCloudManagementCluster.fromMap,
      ),
      managementSubnetCidr: pulumi.decodeOptionalInput(
        map['managementSubnetCidr'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSubnetCidr: pulumi.decodeOptionalInput(
        map['networkSubnetCidr'],
        pulumi.decodeString,
      ),
      nsxtCertificateThumbprint: pulumi.decodeOptionalInput(
        map['nsxtCertificateThumbprint'],
        pulumi.decodeString,
      ),
      nsxtManagerEndpoint: pulumi.decodeOptionalInput(
        map['nsxtManagerEndpoint'],
        pulumi.decodeString,
      ),
      nsxtPassword: pulumi.decodeOptionalInput(
        map['nsxtPassword'],
        pulumi.decodeString,
      ),
      provisioningSubnetCidr: pulumi.decodeOptionalInput(
        map['provisioningSubnetCidr'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vcenterCertificateThumbprint: pulumi.decodeOptionalInput(
        map['vcenterCertificateThumbprint'],
        pulumi.decodeString,
      ),
      vcenterPassword: pulumi.decodeOptionalInput(
        map['vcenterPassword'],
        pulumi.decodeString,
      ),
      vcsaEndpoint: pulumi.decodeOptionalInput(
        map['vcsaEndpoint'],
        pulumi.decodeString,
      ),
      vmotionSubnetCidr: pulumi.decodeOptionalInput(
        map['vmotionSubnetCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
