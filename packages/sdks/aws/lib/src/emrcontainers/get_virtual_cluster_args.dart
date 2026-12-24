// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_emrcontainers_get_virtual_cluster_get_virtual_cluster_args_doc}
/// Arguments for getVirtualCluster.
/// {@endtemplate}
/// {@macro pulumi_emrcontainers_get_virtual_cluster_get_virtual_cluster_args_doc}
class const GetVirtualClusterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the cluster.
  required final pulumi.Input<String> virtualClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'virtualClusterId': virtualClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualClusterId: pulumi.decodeInput(
        map['virtualClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
