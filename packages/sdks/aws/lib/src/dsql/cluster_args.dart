// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_multi_region_properties.dart';
import 'cluster_timeouts.dart';

/// {@template pulumi_dsql_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_dsql_cluster_cluster_args_doc}
class const ClusterArgs({
  /// Whether deletion protection is enabled in this cluster.
  /// Default value is `false`.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Destroys cluster even if `deletionProtectionEnabled` is set to `true`.
  /// Default value is `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// The ARN of the AWS KMS key that encrypts data in the DSQL Cluster, or `"AWS_OWNED_KMS_KEY"`.
  final pulumi.Input<String?>? kmsEncryptionKey,

  /// Multi-region properties of the DSQL Cluster.
  final pulumi.Input<ClusterMultiRegionProperties?>? multiRegionProperties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of tags to be associated with the AWS DSQL Cluster resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ClusterTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'forceDestroy': ?forceDestroy,
      'kmsEncryptionKey': ?kmsEncryptionKey,
      'multiRegionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMultiRegionProperties,
            Map<String, dynamic>
          >(multiRegionProperties, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterTimeouts.fromMap,
      ),
    );
  }
}
