// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hcx_response.dart';
import 'management_cluster_response.dart';
import 'network_config_response.dart';
import 'nsx_response.dart';
import 'vcenter_response.dart';

/// Result data returned by getPrivateCloud.
class const GetPrivateCloudResult({
  /// Creation time of this resource.
  final String? createTime,

  /// Time when the resource was scheduled for deletion.
  final String? deleteTime,

  /// User-provided description for this private cloud.
  final String? description,

  /// Time when the resource will be irreversibly deleted.
  final String? expireTime,

  /// HCX appliance.
  final HcxResponse? hcx,

  /// Input only. The management cluster for this private cloud. This field is required during creation of the private cloud to provide details for the default cluster. The following fields can't be changed after private cloud creation: `ManagementCluster.clusterId`, `ManagementCluster.nodeTypeId`.
  final ManagementClusterResponse? managementCluster,

  /// The resource name of this private cloud. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/us-central1-a/privateClouds/my-cloud`
  final String? name,

  /// Network configuration of the private cloud.
  final NetworkConfigResponse? networkConfig,

  /// NSX appliance.
  final NsxResponse? nsx,

  /// State of the resource. New values may be added to this enum when appropriate.
  final String? state,

  /// Optional. Type of the private cloud. Defaults to STANDARD.
  final String? type,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,

  /// Vcenter appliance.
  final VcenterResponse? vcenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'expireTime': ?expireTime,
      'hcx': ?hcx?.toMap(),
      'managementCluster': ?managementCluster?.toMap(),
      'name': ?name,
      'networkConfig': ?networkConfig?.toMap(),
      'nsx': ?nsx?.toMap(),
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vcenter': ?vcenter?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      hcx: pulumi.decodeNullableObject(map['hcx'], HcxResponse.fromMap),
      managementCluster: pulumi.decodeNullableObject(
        map['managementCluster'],
        ManagementClusterResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeNullableObject(
        map['networkConfig'],
        NetworkConfigResponse.fromMap,
      ),
      nsx: pulumi.decodeNullableObject(map['nsx'], NsxResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vcenter: pulumi.decodeNullableObject(
        map['vcenter'],
        VcenterResponse.fromMap,
      ),
    );
  }
}
