// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_encryption_detail.dart';
import 'cluster_multi_region_properties.dart';
import 'cluster_timeouts.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// ARN of the Cluster.
  final pulumi.Input<String?>? arn,

  /// Whether deletion protection is enabled in this cluster.
  /// Default value is `false`.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Encryption configuration details for the DSQL Cluster.
  final pulumi.Input<List<ClusterEncryptionDetail>?>? encryptionDetails,

  /// Destroys cluster even if `deletionProtectionEnabled` is set to `true`.
  /// Default value is `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// Cluster Identifier.
  final pulumi.Input<String?>? identifier,

  /// The ARN of the AWS KMS key that encrypts data in the DSQL Cluster, or `"AWS_OWNED_KMS_KEY"`.
  final pulumi.Input<String?>? kmsEncryptionKey,

  /// Multi-region properties of the DSQL Cluster.
  final pulumi.Input<ClusterMultiRegionProperties?>? multiRegionProperties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of tags to be associated with the AWS DSQL Cluster resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ClusterTimeouts?>? timeouts,

  /// The DSQL Cluster's VPC endpoint service name.
  final pulumi.Input<String?>? vpcEndpointServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'encryptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterEncryptionDetail>,
            List<Map<String, dynamic>>
          >(
            encryptionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterEncryptionDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceDestroy': ?forceDestroy,
      'identifier': ?identifier,
      'kmsEncryptionKey': ?kmsEncryptionKey,
      'multiRegionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMultiRegionProperties,
            Map<String, dynamic>
          >(multiRegionProperties, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcEndpointServiceName': ?vpcEndpointServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      encryptionDetails: pulumi.decodeOptionalInput(
        map['encryptionDetails'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterEncryptionDetail.fromMap),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      kmsEncryptionKey: pulumi.decodeOptionalInput(
        map['kmsEncryptionKey'],
        pulumi.decodeString,
      ),
      multiRegionProperties: pulumi.decodeOptionalObjectInput(
        map['multiRegionProperties'],
        ClusterMultiRegionProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterTimeouts.fromMap,
      ),
      vpcEndpointServiceName: pulumi.decodeOptionalInput(
        map['vpcEndpointServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
