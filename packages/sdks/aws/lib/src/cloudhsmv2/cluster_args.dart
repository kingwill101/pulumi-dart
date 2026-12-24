// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudhsmv2_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_cloudhsmv2_cluster_cluster_args_doc}
class const ClusterArgs({
  /// The type of HSM module in the cluster. Currently, `hsm1.medium` and `hsm2m.medium` are supported.
  required final pulumi.Input<String> hsmType,

  /// The mode to use in the cluster. The allowed values are `FIPS` and `NON_FIPS`. This field is required if `hsmType` is `hsm2m.medium`.
  final pulumi.Input<String?>? mode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of Cloud HSM v2 cluster backup to be restored.
  final pulumi.Input<String?>? sourceBackupIdentifier,

  /// The IDs of subnets in which cluster will operate.
  required final pulumi.Input<List<String>> subnetIds,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hsmType': hsmType,
      'mode': ?mode,
      'region': ?region,
      'sourceBackupIdentifier': ?sourceBackupIdentifier,
      'subnetIds': subnetIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hsmType: pulumi.decodeInput(map['hsmType'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceBackupIdentifier: pulumi.decodeOptionalInput(
        map['sourceBackupIdentifier'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
