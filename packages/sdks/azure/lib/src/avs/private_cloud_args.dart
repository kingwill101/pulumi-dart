// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_cloud_management_cluster.dart';

/// {@template pulumi_avs_private_cloud_private_cloud_args_doc}
/// The set of arguments for PrivateCloud.
/// {@endtemplate}
/// {@macro pulumi_avs_private_cloud_private_cloud_args_doc}
class const PrivateCloudArgs({
  /// Is the Azure VMware Solution Private Cloud connected to the internet? This field can not be updated with `management_cluster[0].size` together.
  /// &gt; **Note:** `internetConnectionEnabled` and `management_cluster[0].size` cannot be updated at the same time.
  final pulumi.Input<bool?>? internetConnectionEnabled,

  /// The Azure Region where the Azure VMware Solution Private Cloud should exist. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? location,

  /// A `managementCluster` block as defined below.
  /// &gt; **Note:** `internetConnectionEnabled` and `management_cluster[0].size` cannot be updated at the same time.
  required final pulumi.Input<PrivateCloudManagementCluster> managementCluster,

  /// The name which should be used for this Azure VMware Solution Private Cloud. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? name,

  /// The subnet which should be unique across virtual network in your subscription as well as on-premise. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  required final pulumi.Input<String> networkSubnetCidr,

  /// The password of the VMware NSX Manager cloudadmin. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? nsxtPassword,

  /// The name of the Resource Group where the Azure VMware Solution Private Cloud should exist. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Name of the SKU used for this Azure VMware Solution Private Cloud. Possible values are `av20`, `av36`, `av36t`, `av36p`, `av36pt`, `av48`, `av48t`, `av52`, `av52t`, and `av64`. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  required final pulumi.Input<String> skuName,

  /// A mapping of tags which should be assigned to the Azure VMware Solution Private Cloud.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The password of the VMware vCenter Server cloudadmin. Changing this forces a new Azure VMware Solution Private Cloud to be created.
  final pulumi.Input<String?>? vcenterPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetConnectionEnabled': ?internetConnectionEnabled,
      'location': ?location,
      'managementCluster':
          pulumi.Input.mapInputValue<
            PrivateCloudManagementCluster,
            Map<String, dynamic>
          >(managementCluster, (value) => value.toMap()),
      'name': ?name,
      'networkSubnetCidr': networkSubnetCidr,
      'nsxtPassword': ?nsxtPassword,
      'resourceGroupName': resourceGroupName,
      'skuName': skuName,
      'tags': ?tags,
      'vcenterPassword': ?vcenterPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetConnectionEnabled: pulumi.decodeOptionalInput(
        map['internetConnectionEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementCluster: pulumi.decodeObjectInput(
        map['managementCluster'],
        PrivateCloudManagementCluster.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkSubnetCidr: pulumi.decodeInput(
        map['networkSubnetCidr'],
        pulumi.decodeString,
      ),
      nsxtPassword: pulumi.decodeOptionalInput(
        map['nsxtPassword'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vcenterPassword: pulumi.decodeOptionalInput(
        map['vcenterPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
