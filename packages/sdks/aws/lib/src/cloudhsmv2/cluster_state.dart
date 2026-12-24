// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_certificate.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// The list of cluster certificates.
  final pulumi.Input<List<ClusterClusterCertificate>?>? clusterCertificates,

  /// The ID of the CloudHSM cluster.
  final pulumi.Input<String?>? clusterId,

  /// The state of the CloudHSM cluster.
  final pulumi.Input<String?>? clusterState,

  /// The type of HSM module in the cluster. Currently, `hsm1.medium` and `hsm2m.medium` are supported.
  final pulumi.Input<String?>? hsmType,

  /// The mode to use in the cluster. The allowed values are `FIPS` and `NON_FIPS`. This field is required if `hsmType` is `hsm2m.medium`.
  final pulumi.Input<String?>? mode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the security group associated with the CloudHSM cluster.
  final pulumi.Input<String?>? securityGroupId,

  /// ID of Cloud HSM v2 cluster backup to be restored.
  final pulumi.Input<String?>? sourceBackupIdentifier,

  /// The IDs of subnets in which cluster will operate.
  final pulumi.Input<List<String>?>? subnetIds,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The ID of the VPC that the CloudHSM cluster resides in.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClusterCertificate>,
            List<Map<String, dynamic>>
          >(
            clusterCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterId': ?clusterId,
      'clusterState': ?clusterState,
      'hsmType': ?hsmType,
      'mode': ?mode,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'sourceBackupIdentifier': ?sourceBackupIdentifier,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterCertificates: pulumi.decodeOptionalInput(
        map['clusterCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterClusterCertificate.fromMap),
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      clusterState: pulumi.decodeOptionalInput(
        map['clusterState'],
        pulumi.decodeString,
      ),
      hsmType: pulumi.decodeOptionalInput(map['hsmType'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      sourceBackupIdentifier: pulumi.decodeOptionalInput(
        map['sourceBackupIdentifier'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
