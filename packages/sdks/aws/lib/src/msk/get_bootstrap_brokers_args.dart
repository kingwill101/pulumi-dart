// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_msk_get_bootstrap_brokers_get_bootstrap_brokers_args_doc}
/// Arguments for getBootstrapBrokers.
/// {@endtemplate}
/// {@macro pulumi_msk_get_bootstrap_brokers_get_bootstrap_brokers_args_doc}
class const GetBootstrapBrokersArgs({
  /// ARN of the cluster the nodes belong to.
  required final pulumi.Input<String> clusterArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterArn': clusterArn, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
