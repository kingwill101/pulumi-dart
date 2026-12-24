// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_global_cluster_get_global_cluster_args_doc}
/// Arguments for getGlobalCluster.
/// {@endtemplate}
/// {@macro pulumi_rds_get_global_cluster_get_global_cluster_args_doc}
class const GetGlobalClusterArgs({
  /// Global cluster identifier of the RDS global cluster.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> identifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifier': identifier, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
